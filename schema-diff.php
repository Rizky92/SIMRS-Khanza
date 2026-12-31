<?php

/**
 * MariaDB Schema Diff Tool
 *
 * Compares two database schemas and generates DDL migration statements.
 *
 * Usage:
 *   php schema-diff.php <source_db> <target_db> [options]
 *
 * Options:
 *   --host=<host>       Database host (default: localhost)
 *   --port=<port>       Database port (default: 3306)
 *   --user=<user>       Database user (default: root)
 *   --pass=<pass>       Database password (default: empty)
 *   --output=<file>     Write output to file instead of stdout
 *   --tables=<list>     Compare only these tables (comma-separated)
 *   --exclude=<list>    Exclude these tables (comma-separated)
 *   --migrate           Execute DDL directly against the current database
 *   --with-drop         Allow all DROP statements
 *   --with-drop-table   Allow DROP TABLE statements
 *   --with-drop-column  Allow DROP COLUMN/INDEX/FK statements
 *   --yes               Skip confirmation prompt when using --migrate
 *
 * Reference database preparation (runs before the comparison):
 *   --rebuild           DROP and CREATE the latest database, then import the base and modified dumps
 *   --base=<file>       Base schema dump (default: sik.sql)
 *   --modif=<file>      Modified schema applied on top of the base (default: sik_modif.sql)
 *   --no-base           Skip the base dump
 *   --no-modif          Skip the modified dump
 *   --charset=<cs>      Charset used by --rebuild (default: latin1)
 *   --collate=<col>     Collation used by --rebuild (default: latin1_swedish_ci)
 *   --mysql=<path>      Path to the mysql client binary (default: mysql)
 *
 * Post-migration (runs against the current database, requires --migrate):
 *   --post=<file>       SQL file to import after a successful migration. Repeatable, and each
 *                       value may itself be a comma-separated list. Imported in the order given.
 *
 * Presets (mutually exclusive — pick at most one):
 *   --default-migrate-yes   Full rebuild-and-migrate run, drops included:
 *                           --rebuild --with-drop --migrate --yes
 *                           --post=sik_bersih.sql,sik_local_update.sql
 *                           --output=migrate-<yyyy-mm-dd>.sql
 *   --safe-migrate-yes      Same run without any drops, so nothing existing in the current
 *                           database is removed — only additive DDL is applied:
 *                           --rebuild --migrate --yes --post=sik_local_update.sql
 *                           --output=migrate-<yyyy-mm-dd>-safe.sql
 *                           Passing --with-drop/--with-drop-table/--with-drop-column alongside
 *                           a safe preset is rejected rather than silently honoured.
 *   --default-migrate-dry   Dry run of --default-migrate-yes: rebuild and generate the DDL,
 *                           but apply nothing and import nothing.
 *                           --rebuild --with-drop --output=migrate-<yyyy-mm-dd>-dry.sql
 *   --safe-migrate-dry      Dry run of --safe-migrate-yes:
 *                           --rebuild --output=migrate-<yyyy-mm-dd>-safe-dry.sql
 *
 *   Options given explicitly still win, so a preset can be narrowed (e.g.
 *   --default-migrate-yes --post=other.sql), but not switched off. The dry presets leave
 *   --yes alone, so the DROP DATABASE confirmation for --rebuild is still asked; add --yes
 *   to run them unattended.
 *
 *   All four presets include --rebuild, which DROPs and recreates the FIRST positional
 *   database. The no-drop guarantee of the safe presets covers the second positional
 *   (current) database only. Reversing the argument order to back-sync a live database
 *   into the reference schema would therefore wipe the live one — drop --rebuild for that
 *   direction, e.g. `php schema-diff.php sik khanza --port=3307 --migrate --yes`.
 *
 * First positional arg  = latest/updated database
 * Second positional arg = current database
 * Generates DDL to migrate current → latest.
 *
 * Example — rebuild the reference schema from sik.sql + sik_modif.sql, migrate
 * the live database, then re-apply local data:
 *   php schema-diff.php khanza sik --port=3307 --default-migrate-yes
 *
 * which is equivalent to:
 *   php schema-diff.php khanza sik --port=3307 --rebuild \
 *       --post=sik_bersih.sql,sik_local_update.sql \
 *       --with-drop --migrate --yes --output=migrate-<yyyy-mm-dd>.sql
 *
 * Example — back-sync new tables added to the target into the source without removing
 * anything, previewing the DDL first:
 *   php schema-diff.php khanza sik --port=3307 --safe-migrate-dry
 *   php schema-diff.php khanza sik --port=3307 --safe-migrate-yes
 */

if (php_sapi_name() !== 'cli') {
    die('CLI only.');
}

$presets = migratePresets();

$opts = parseArgs($argv);
$presetName = selectPreset($opts, $presets);

if (null !== $presetName) {
    $opts = applyMigratePreset($opts, $presets[$presetName]);
}

if (empty($opts['latest']) || empty($opts['current'])) {
    $presetUsage = '[--' . implode('] [--', array_keys($presets)) . ']';
    fwrite(STDERR, "Usage: php schema-diff.php <latest_db> <current_db> [--host=localhost] [--port=3306] [--user=root] [--pass=] [--output=file] [--tables=t1,t2] [--exclude=t1,t2] [--migrate] [--with-drop] [--with-drop-table] [--with-drop-column] [--yes] [--rebuild] [--base=sik.sql] [--modif=sik_modif.sql] [--no-base] [--no-modif] [--charset=latin1] [--collate=latin1_swedish_ci] [--mysql=path] [--post=a.sql [--post=b.sql]] {$presetUsage}\n");
    exit(1);
}

$host = $opts['host'] ?? 'localhost';
$port = $opts['port'] ?? '3306';
$user = $opts['user'] ?? 'root';
$pass = $opts['pass'] ?? '';
$doMigrate = isset($opts['migrate']);
$withDropAll = isset($opts['with-drop']);
$noDropTable = !$withDropAll && !isset($opts['with-drop-table']);
$noDropColumn = !$withDropAll && !isset($opts['with-drop-column']);
$skipConfirm = isset($opts['yes']);
$onlyTables = !empty($opts['tables']) ? array_map('trim', explode(',', $opts['tables'])) : [];
$excludeTables = !empty($opts['exclude']) ? array_map('trim', explode(',', $opts['exclude'])) : [];
$doRebuild = isset($opts['rebuild']);
$baseFile = !empty($opts['base']) ? $opts['base'] : 'sik.sql';
$modifFile = !empty($opts['modif']) ? $opts['modif'] : 'sik_modif.sql';
$postFiles = collectFiles($opts['post'] ?? null);
$charset = $opts['charset'] ?? 'latin1';
$collate = $opts['collate'] ?? 'latin1_swedish_ci';
$mysqlBin = $opts['mysql'] ?? 'mysql';

$loadFiles = [];
if ($doRebuild) {
    if (!isset($opts['no-base'])) {
        $loadFiles[] = $baseFile;
    }
    if (!isset($opts['no-modif'])) {
        $loadFiles[] = $modifFile;
    }
}

if (null !== $presetName) {
    $loaded = $loadFiles ? implode(' + ', $loadFiles) : 'none';
    $drops = $noDropTable && $noDropColumn ? 'without drops' : 'with drops';
    $rebuilt = $doRebuild ? "rebuild `{$opts['latest']}` from {$loaded}" : 'no rebuild';
    if ($doMigrate) {
        $posted = $postFiles ? implode(' + ', $postFiles) : 'none';
        fwrite(STDERR, "Preset --{$presetName}: {$rebuilt}, migrate `{$opts['current']}` {$drops}, then apply {$posted}.\n");
    } else {
        fwrite(STDERR, "Preset --{$presetName}: {$rebuilt}, generate DDL for `{$opts['current']}` {$drops}, apply nothing.\n");
    }
    if ($doRebuild) {
        fwrite(STDERR, "Preset --{$presetName}: `{$opts['latest']}` is DROPped and recreated — the no-drop guarantee covers `{$opts['current']}` only.\n");
    }
    fwrite(STDERR, "Preset --{$presetName}: DDL written to {$opts['output']}.\n");
}

$latest = $opts['latest'];
$current = $opts['current'];

if ($postFiles && !$doMigrate) {
    fwrite(STDERR, "--post requires --migrate.\n");
    exit(1);
}

if ($doRebuild && $latest === $current) {
    fwrite(STDERR, "--rebuild targets the latest database, which must differ from the current database.\n");
    exit(1);
}

foreach ($loadFiles as $file) {
    if (!is_readable($file)) {
        fwrite(STDERR, "Dump file not readable: {$file}\n");
        fwrite(STDERR, "Point --base/--modif at the right files, or skip one with --no-base/--no-modif.\n");
        exit(1);
    }
}

foreach ($postFiles as $file) {
    if (!is_readable($file)) {
        fwrite(STDERR, "Post-migration file not readable: {$file}\n");
        exit(1);
    }
}

if ($doRebuild) {
    assertSafeIdentifier($latest, 'database name');
    assertSafeIdentifier($charset, 'charset');
    assertSafeIdentifier($collate, 'collation');
}

try {
    $pdo = new PDO("mysql:host={$host};port={$port}", $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    ]);
} catch (PDOException $e) {
    fwrite(STDERR, "Connection failed: " . $e->getMessage() . "\n");
    exit(1);
}

if ($doRebuild && !$skipConfirm) {
    fwrite(STDERR, "About to DROP DATABASE `{$latest}` and recreate it. Type 'yes' to proceed: ");
    if (trim(fgets(STDIN)) !== 'yes') {
        fwrite(STDERR, "Aborted.\n");
        exit(1);
    }
}

if ($doRebuild) {
    fwrite(STDERR, "Rebuilding `{$latest}` ({$charset}/{$collate})...\n");
    try {
        $pdo->exec("DROP DATABASE IF EXISTS `{$latest}`");
        $pdo->exec("CREATE DATABASE `{$latest}` CHARACTER SET = {$charset} COLLATE = {$collate}");
    } catch (PDOException $e) {
        fwrite(STDERR, "Rebuild failed: " . $e->getMessage() . "\n");
        exit(1);
    }
}

foreach ($loadFiles as $file) {
    importSqlFile($mysqlBin, $host, $port, $user, $pass, $latest, $file);
}

// Verify both databases exist
foreach ([$latest, $current] as $db) {
    $stmt = $pdo->prepare("SELECT SCHEMA_NAME FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME = ?");
    $stmt->execute([$db]);
    if (!$stmt->fetch()) {
        fwrite(STDERR, "Database '{$db}' not found.\n");
        exit(1);
    }
}

fwrite(STDERR, "Comparing: {$latest} → {$current}\n");

// Bulk-load all schema metadata (6 queries total instead of 3 per table)
fwrite(STDERR, "Loading schema metadata...\n");

$srcTables = getTables($pdo, $current);
$tgtTables = getTables($pdo, $latest);
$srcAllCols = getAllColumns($pdo, $current);
$tgtAllCols = getAllColumns($pdo, $latest);
$srcAllIdx = getAllIndexes($pdo, $current);
$tgtAllIdx = getAllIndexes($pdo, $latest);
$srcAllFks = getAllForeignKeys($pdo, $current);
$tgtAllFks = getAllForeignKeys($pdo, $latest);

fwrite(STDERR, "Metadata loaded.\n");

// Apply table filters
if ($onlyTables) {
    $srcTables = array_intersect_key($srcTables, array_flip($onlyTables));
    $tgtTables = array_intersect_key($tgtTables, array_flip($onlyTables));
}
if ($excludeTables) {
    $srcTables = array_diff_key($srcTables, array_flip($excludeTables));
    $tgtTables = array_diff_key($tgtTables, array_flip($excludeTables));
}

$newTables = array_diff(array_keys($tgtTables), array_keys($srcTables));
$droppedTables = array_diff(array_keys($srcTables), array_keys($tgtTables));
$commonTables = array_intersect(array_keys($srcTables), array_keys($tgtTables));

$latestCount = count($tgtTables);
$currentCount = count($srcTables);
fwrite(STDERR, "Latest tables: {$latestCount}, Current tables: {$currentCount}\n");
fwrite(STDERR, "New: " . count($newTables) . ", Dropped: " . count($droppedTables) . ", Common: " . count($commonTables) . "\n");

// Build forward DDL (current → latest)
$ddl = buildDdl($pdo, $current, $latest, $srcTables, $tgtTables, $srcAllCols, $tgtAllCols, $srcAllIdx, $tgtAllIdx, $srcAllFks, $tgtAllFks, $noDropTable, $noDropColumn);

// Extract executable statements (skip comments and blank lines)
$statements = [];
foreach ($ddl as $line) {
    if ($line !== '' && !str_starts_with($line, '--')) {
        $statements[] = $line;
    }
}

$output = implode("\n", $ddl);

if (count($statements) <= 2) {
    // Only FK_CHECKS toggle, no actual changes
    fwrite(STDERR, "No differences found.\n");
    if (!empty($opts['output'])) {
        file_put_contents($opts['output'], '');
        fwrite(STDERR, "Cleared {$opts['output']}\n");
    }
    foreach ($postFiles as $file) {
        importSqlFile($mysqlBin, $host, $port, $user, $pass, $current, $file);
    }
    exit(0);
}

fwrite(STDERR, "Generated " . (count($statements) - 2) . " DDL statement(s).\n");

if (!empty($opts['output'])) {
    file_put_contents($opts['output'], $output);
    fwrite(STDERR, "Written to {$opts['output']}\n");
}

if (!$doMigrate) {
    if (empty($opts['output'])) {
        echo $output;
    }
    exit(0);
}

// === Migrate mode ===

// Generate full rollback script (reverse direction: latest → current) and save for reference
fwrite(STDERR, "Generating rollback script...\n");
$rollbackDdl = buildDdl($pdo, $latest, $current, $tgtTables, $srcTables, $tgtAllCols, $srcAllCols, $tgtAllIdx, $srcAllIdx, $tgtAllFks, $srcAllFks, $noDropTable, $noDropColumn);
$rollbackFile = 'rollback_' . date('Ymd_His') . '.sql';
file_put_contents($rollbackFile, implode("\n", $rollbackDdl));
fwrite(STDERR, "Rollback script saved to: {$rollbackFile}\n");

// Build a forward→reverse mapping so we can revert only what was applied
$rollbackStatements = [];
foreach ($rollbackDdl as $line) {
    if ($line !== '' && !str_starts_with($line, '--')) {
        $rollbackStatements[] = $line;
    }
}
$reverseMap = buildReverseMap($statements, $rollbackStatements, $srcAllFks);

// Warning
fwrite(STDERR, "\n");
fwrite(STDERR, "╔══════════════════════════════════════════════════════════════╗\n");
fwrite(STDERR, "║  WARNING: THIS WILL DIRECTLY MODIFY DATABASE `{$current}`\n");
fwrite(STDERR, "║\n");
fwrite(STDERR, "║  " . (count($statements) - 2) . " DDL statement(s) will be executed.\n");
fwrite(STDERR, "║  This action is DESTRUCTIVE and may cause DATA LOSS.\n");
fwrite(STDERR, "║\n");
fwrite(STDERR, "║  A rollback script has been saved to: {$rollbackFile}\n");
fwrite(STDERR, "║  On failure, applied changes will be automatically reverted.\n");
fwrite(STDERR, "╚══════════════════════════════════════════════════════════════╝\n");
fwrite(STDERR, "\n");

if (!$skipConfirm) {
    fwrite(STDERR, "Type 'yes' to proceed: ");
    $answer = trim(fgets(STDIN));
    if ($answer !== 'yes') {
        fwrite(STDERR, "Aborted.\n");
        exit(1);
    }
}

// Execute statements one by one, tracking reverse for each applied
$pdo->exec("USE `{$current}`");
$pdo->exec("SET FOREIGN_KEY_CHECKS = 0");
$appliedReverse = [];
$foreignKeyReverse = [];
$failed = false;
$appliedCount = 0;

foreach ($statements as $i => $stmt) {
    try {
        execDdl($pdo, $stmt);
        $appliedCount++;
        // Track the reverse statement(s) for this forward statement.
        // ADD COLUMN reverses are appended (preserving ordinal order) because their
        // AFTER clauses create dependencies: a column referenced in AFTER must be
        // restored before the column that depends on it. array_unshift would invert
        // the drop order and break those references. All other reverses are prepended
        // for standard last-in-first-out rollback ordering, except restored foreign keys, which
        // run last because the server rejects changes to a column while a key still uses it.
        if (isset($reverseMap[$i])) {
            foreach ($reverseMap[$i] as $rev) {
                if (preg_match('/^ALTER TABLE `[^`]+` ADD CONSTRAINT /i', $rev)) {
                    $foreignKeyReverse[] = $rev;
                } elseif (preg_match('/ALTER TABLE .* ADD COLUMN /i', $rev)) {
                    $appliedReverse[] = $rev;
                } else {
                    array_unshift($appliedReverse, $rev);
                }
            }
        }
        fwrite(STDERR, "  [OK] " . mb_strimwidth($stmt, 0, 100, '...') . "\n");
    } catch (PDOException $e) {
        $failed = true;
        fwrite(STDERR, "  [FAIL] " . mb_strimwidth($stmt, 0, 100, '...') . "\n");
        fwrite(STDERR, "  Error: " . $e->getMessage() . "\n");
        break;
    }
}

if ($failed) {
    fwrite(STDERR, "\nMigration failed after {$appliedCount} statement(s). Reverting applied changes...\n");

    // Always ensure FK checks are off during revert
    try { $pdo->exec("SET FOREIGN_KEY_CHECKS = 0;"); } catch (PDOException $e) {}

    foreach (array_merge($appliedReverse, $foreignKeyReverse) as $stmt) {
        try {
            execDdl($pdo, $stmt);
            fwrite(STDERR, "  [REVERTED] " . mb_strimwidth($stmt, 0, 100, '...') . "\n");
        } catch (PDOException $e) {
            fwrite(STDERR, "  [REVERT FAIL] " . mb_strimwidth($stmt, 0, 100, '...') . "\n");
            fwrite(STDERR, "  Error: " . $e->getMessage() . "\n");
        }
    }

    try { $pdo->exec("SET FOREIGN_KEY_CHECKS = 1;"); } catch (PDOException $e) {}

    fwrite(STDERR, "Revert completed. Full rollback script at: {$rollbackFile}\n");
    exit(1);
} else {
    fwrite(STDERR, "\nMigration completed. " . ($appliedCount - 2) . " DDL statement(s) applied.\n");
    fwrite(STDERR, "Rollback script kept at: {$rollbackFile}\n");
}

foreach ($postFiles as $file) {
    importSqlFile($mysqlBin, $host, $port, $user, $pass, $current, $file);
}

// ========== Functions ==========

function parseArgs(array $argv): array
{
    $repeatable = ['post'];
    $result = [];
    $positional = [];
    for ($i = 1; $i < count($argv); $i++) {
        $arg = $argv[$i];
        if (str_starts_with($arg, '--')) {
            $arg = substr($arg, 2);
            if (str_contains($arg, '=')) {
                [$key, $val] = explode('=', $arg, 2);
                if (in_array($key, $repeatable, true) && isset($result[$key])) {
                    $result[$key] = array_merge((array) $result[$key], [$val]);
                } else {
                    $result[$key] = $val;
                }
            } else {
                $result[$arg] = true;
            }
        } else {
            $positional[] = $arg;
        }
    }
    $result['latest'] = $positional[0] ?? null;
    $result['current'] = $positional[1] ?? null;
    return $result;
}

/**
 * The rebuild-and-migrate shorthands, keyed by flag name.
 *
 * 'drops'   — allow DROP statements against the current database.
 * 'migrate' — apply the DDL (and the post-migration imports) instead of only
 *             generating it. Dry variants deliberately leave 'yes' unset so the
 *             DROP DATABASE prompt of --rebuild is still asked.
 * 'suffix'  — appended to the generated output filename so the four presets
 *             never overwrite each other's DDL.
 * 'post'    — post-migration imports supplied when --post was not given, in the
 *             order they must run. Only consulted by the migrating presets.
 */
function migratePresets(): array
{
    return [
        'default-migrate-yes' => ['drops' => true, 'migrate' => true, 'suffix' => '', 'post' => ['sik_bersih.sql', 'sik_local_update.sql']],
        'safe-migrate-yes'    => ['drops' => false, 'migrate' => true, 'suffix' => '-safe', 'post' => ['sik_local_update.sql']],
        'default-migrate-dry' => ['drops' => true, 'migrate' => false, 'suffix' => '-dry', 'post' => []],
        'safe-migrate-dry'    => ['drops' => false, 'migrate' => false, 'suffix' => '-safe-dry', 'post' => []],
    ];
}

/**
 * Resolves which preset was requested, rejecting combinations that contradict
 * each other. A safe preset paired with an explicit drop flag is an error
 * rather than a silent win for either side, because both readings are
 * plausible and only one of them is safe.
 */
function selectPreset(array $opts, array $presets): ?string
{
    $given = array_values(array_intersect(array_keys($presets), array_keys($opts)));

    if (1 < count($given)) {
        fwrite(STDERR, "Presets are mutually exclusive, but got: --" . implode(' --', $given) . "\n");
        exit(1);
    }
    if (!$given) {
        return null;
    }

    $name = $given[0];
    if (!$presets[$name]['drops']) {
        $dropFlags = array_values(array_intersect(['with-drop', 'with-drop-table', 'with-drop-column'], array_keys($opts)));
        if ($dropFlags) {
            fwrite(STDERR, "--{$name} allows no drops, but got: --" . implode(' --', $dropFlags) . "\n");
            fwrite(STDERR, "Use --default-migrate-yes for the dropping variant, or drop the conflicting flag.\n");
            exit(1);
        }
    }

    return $name;
}

/**
 * Fills in the flags for the chosen preset. Options passed explicitly are left
 * untouched, so the preset only ever supplies what is missing.
 */
function applyMigratePreset(array $opts, array $preset): array
{
    $flags = ['rebuild'];
    if ($preset['drops']) {
        $flags[] = 'with-drop';
    }
    if ($preset['migrate']) {
        $flags[] = 'migrate';
        $flags[] = 'yes';
    }

    foreach ($flags as $flag) {
        if (!isset($opts[$flag])) {
            $opts[$flag] = true;
        }
    }
    if ($preset['migrate'] && !isset($opts['post']) && $preset['post']) {
        $opts['post'] = $preset['post'];
    }
    if (empty($opts['output'])) {
        $opts['output'] = 'migrate-' . date('Y-m-d') . $preset['suffix'] . '.sql';
    }
    return $opts;
}

/**
 * Normalizes a repeatable file option into a flat, ordered list. Accepts a
 * single value, repeated values, or comma-separated lists in any combination.
 */
function collectFiles(string|array|null $value): array
{
    $files = [];
    foreach ((array) $value as $entry) {
        foreach (explode(',', $entry) as $file) {
            $file = trim($file);
            if ('' !== $file) {
                $files[] = $file;
            }
        }
    }
    return $files;
}

function assertSafeIdentifier(string $value, string $label): void
{
    if (!preg_match('/^[A-Za-z0-9_]+$/', $value)) {
        fwrite(STDERR, "Invalid {$label}: '{$value}'\n");
        exit(1);
    }
}

/**
 * Pipes an SQL dump into the mysql client. The file is attached directly as the
 * child process' stdin, so no shell redirection or quoting is involved, and the
 * password travels through MYSQL_PWD instead of the command line.
 */
function importSqlFile(string $mysqlBin, string $host, string $port, string $user, string $pass, string $db, string $file): void
{
    $size = round(filesize($file) / 1048576, 1);
    fwrite(STDERR, "Importing {$file} ({$size} MB) into `{$db}`...\n");
    $start = microtime(true);

    $descriptors = [
        0 => ['file', $file, 'r'],
        1 => ['pipe', 'w'],
        2 => ['pipe', 'w'],
    ];
    $env = '' !== $pass ? array_merge(getenv(), ['MYSQL_PWD' => $pass]) : null;
    $proc = @proc_open([$mysqlBin, "--host={$host}", "--port={$port}", "--user={$user}", $db], $descriptors, $pipes, null, $env);

    if (!is_resource($proc)) {
        fwrite(STDERR, "Could not run '{$mysqlBin}'. Point --mysql at the client binary.\n");
        exit(1);
    }

    stream_set_blocking($pipes[1], false);
    stream_set_blocking($pipes[2], false);

    $output = '';
    $write = null;
    $except = null;
    while (true) {
        $read = [];
        foreach ([1, 2] as $i) {
            if (!feof($pipes[$i])) {
                $read[] = $pipes[$i];
            }
        }
        if (!$read) {
            break;
        }
        if (0 < stream_select($read, $write, $except, 1)) {
            foreach ($read as $stream) {
                $output .= stream_get_contents($stream);
            }
        }
    }

    fclose($pipes[1]);
    fclose($pipes[2]);
    $code = proc_close($proc);
    $elapsed = round(microtime(true) - $start, 1);

    if (0 !== $code) {
        fwrite(STDERR, "Import of {$file} failed (exit {$code}).\n");
        if ('' !== trim($output)) {
            fwrite(STDERR, trim($output) . "\n");
        }
        exit(1);
    }

    if ('' !== trim($output)) {
        fwrite(STDERR, trim($output) . "\n");
    }
    fwrite(STDERR, "Imported {$file} in {$elapsed}s.\n");
}

/**
 * Instantly dropped columns keep counting towards the row size until the table is rebuilt, so a
 * definition that fits can still be refused with error 1118. Rebuild once and retry.
 */
function execDdl(PDO $pdo, string $stmt): void
{
    try {
        $pdo->exec($stmt);
    } catch (PDOException $e) {
        $table = extractTableName($stmt);
        if (1118 !== ($e->errorInfo[1] ?? null) || null === $table || !preg_match('/^ALTER\s+TABLE/i', $stmt)) {
            throw $e;
        }
        $pdo->exec("ALTER TABLE `{$table}` FORCE");
        $pdo->exec($stmt);
    }
}

function getTables(PDO $pdo, string $db): array
{
    $stmt = $pdo->prepare("
        SELECT TABLE_NAME, ENGINE, TABLE_COLLATION, ROW_FORMAT
        FROM INFORMATION_SCHEMA.TABLES
        WHERE TABLE_SCHEMA = ? AND TABLE_TYPE = 'BASE TABLE'
        ORDER BY TABLE_NAME
    ");
    $stmt->execute([$db]);
    $tables = [];
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $tables[$row['TABLE_NAME']] = $row;
    }
    return $tables;
}

function getAllColumns(PDO $pdo, string $db): array
{
    $stmt = $pdo->prepare("
        SELECT TABLE_NAME, COLUMN_NAME, COLUMN_TYPE, IS_NULLABLE, COLUMN_DEFAULT, EXTRA, COLUMN_KEY, ORDINAL_POSITION
        FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = ?
        ORDER BY TABLE_NAME, ORDINAL_POSITION
    ");
    $stmt->execute([$db]);
    $cols = [];
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $table = $row['TABLE_NAME'];
        if (!isset($cols[$table])) {
            $cols[$table] = [];
        }
        $cols[$table][$row['COLUMN_NAME']] = $row;
    }
    return $cols;
}

function getAllIndexes(PDO $pdo, string $db): array
{
    $stmt = $pdo->prepare("
        SELECT TABLE_NAME, INDEX_NAME, NON_UNIQUE, COLUMN_NAME, SEQ_IN_INDEX
        FROM INFORMATION_SCHEMA.STATISTICS
        WHERE TABLE_SCHEMA = ?
        ORDER BY TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX
    ");
    $stmt->execute([$db]);
    $indexes = [];
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $table = $row['TABLE_NAME'];
        $name = $row['INDEX_NAME'];
        if (!isset($indexes[$table])) {
            $indexes[$table] = [];
        }
        if (!isset($indexes[$table][$name])) {
            $indexes[$table][$name] = ['non_unique' => $row['NON_UNIQUE'], 'columns' => []];
        }
        $indexes[$table][$name]['columns'][] = $row['COLUMN_NAME'];
    }
    return $indexes;
}

function getAllForeignKeys(PDO $pdo, string $db): array
{
    $stmt = $pdo->prepare("
        SELECT
            kcu.TABLE_NAME,
            kcu.CONSTRAINT_NAME,
            kcu.COLUMN_NAME,
            kcu.ORDINAL_POSITION,
            kcu.REFERENCED_TABLE_NAME,
            kcu.REFERENCED_COLUMN_NAME,
            rc.UPDATE_RULE,
            rc.DELETE_RULE
        FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE kcu
        JOIN INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS rc
            ON rc.CONSTRAINT_SCHEMA = kcu.TABLE_SCHEMA
            AND rc.CONSTRAINT_NAME = kcu.CONSTRAINT_NAME
        WHERE kcu.TABLE_SCHEMA = ?
            AND kcu.REFERENCED_TABLE_NAME IS NOT NULL
        ORDER BY kcu.TABLE_NAME, kcu.CONSTRAINT_NAME, kcu.ORDINAL_POSITION
    ");
    $stmt->execute([$db]);
    $fks = [];
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $table = $row['TABLE_NAME'];
        $name = $row['CONSTRAINT_NAME'];
        if (!isset($fks[$table])) {
            $fks[$table] = [];
        }
        if (!isset($fks[$table][$name])) {
            $fks[$table][$name] = [
                'columns' => [],
                'ref_table' => $row['REFERENCED_TABLE_NAME'],
                'ref_columns' => [],
                'update_rule' => normalizeFkRule($row['UPDATE_RULE']),
                'delete_rule' => normalizeFkRule($row['DELETE_RULE']),
            ];
        }
        $fks[$table][$name]['columns'][] = $row['COLUMN_NAME'];
        $fks[$table][$name]['ref_columns'][] = $row['REFERENCED_COLUMN_NAME'];
    }
    return $fks;
}

/**
 * Returns [createDdl, fkStatements[]] where createDdl has FK constraints
 * stripped out, and fkStatements are separate ALTER TABLE ADD CONSTRAINT lines.
 */
function getCreateTable(PDO $pdo, string $db, string $table): array
{
    $stmt = $pdo->query("SHOW CREATE TABLE `{$db}`.`{$table}`");
    $row = $stmt->fetch(PDO::FETCH_NUM);
    $ddl = $row[1];

    // Strip database qualifier from REFERENCES `db`.`table` → REFERENCES `table`
    $ddl = preg_replace('/REFERENCES\s+`' . preg_quote($db, '/') . '`\.`/', 'REFERENCES `', $ddl);

    // Extract and remove CONSTRAINT ... FOREIGN KEY lines from CREATE TABLE
    $fkStatements = [];
    $lines = explode("\n", $ddl);
    $cleaned = [];
    foreach ($lines as $line) {
        if (preg_match('/^\s*CONSTRAINT\s+`([^`]+)`\s+FOREIGN\s+KEY/i', $line)) {
            // Remove trailing comma from the previous cleaned line if needed
            $fkLine = rtrim($line, ", \r\n");
            $fkStatements[] = "ALTER TABLE `{$table}` ADD {$fkLine};";
        } else {
            $cleaned[] = $line;
        }
    }

    // Fix trailing comma on the last column/index line before closing paren
    $createDdl = implode("\n", $cleaned);
    $createDdl = preg_replace('/,(\s*\n\s*\)\s*(ENGINE|DEFAULT|ROW_FORMAT|COLLATE|AUTO_INCREMENT|CHARSET))/i', '$1', $createDdl);

    return [$createDdl, $fkStatements];
}

function compareTableOptions(array $src, array $tgt): ?string
{
    $parts = [];
    if ($src['ENGINE'] !== $tgt['ENGINE']) {
        $parts[] = "ENGINE={$tgt['ENGINE']}";
    }
    if ($src['TABLE_COLLATION'] !== $tgt['TABLE_COLLATION']) {
        $parts[] = "COLLATE={$tgt['TABLE_COLLATION']}";
    }
    return $parts ? implode(' ', $parts) : null;
}

/**
 * COMPACT and REDUNDANT keep the first 768 bytes of every long column inside the row, so a
 * definition that fits in DYNAMIC can exceed the 8126-byte limit there (error 1118).
 */
function needsDynamicRowFormat(array $src, array $tgt): bool
{
    return 'InnoDB' === $src['ENGINE']
        && 'InnoDB' === $tgt['ENGINE']
        && in_array($src['ROW_FORMAT'], ['Compact', 'Redundant'], true)
        && 'Dynamic' === $tgt['ROW_FORMAT'];
}

function columnDef(array $col): string
{
    $def = "`{$col['COLUMN_NAME']}` {$col['COLUMN_TYPE']}";
    $def .= $col['IS_NULLABLE'] === 'NO' ? ' NOT NULL' : ' NULL';
    if ($col['COLUMN_DEFAULT'] !== null) {
        // MariaDB 10.2.7+ already returns COLUMN_DEFAULT correctly quoted/unquoted
        // (e.g. '' for empty string, 'abc' for string literals, 5 for numbers,
        // current_timestamp() for expressions), so emit it verbatim.
        $def .= " DEFAULT {$col['COLUMN_DEFAULT']}";
    } elseif ($col['IS_NULLABLE'] === 'YES') {
        $def .= " DEFAULT NULL";
    }
    if ($col['EXTRA']) {
        $def .= " {$col['EXTRA']}";
    }
    return $def;
}

function columnChanged(array $src, array $tgt): bool
{
    return $src['COLUMN_TYPE'] !== $tgt['COLUMN_TYPE']
        || $src['IS_NULLABLE'] !== $tgt['IS_NULLABLE']
        || $src['COLUMN_DEFAULT'] !== $tgt['COLUMN_DEFAULT']
        || $src['EXTRA'] !== $tgt['EXTRA'];
}

function getAfterClause(string $col, array $order): string
{
    $pos = array_search($col, $order);
    if ($pos === 0) {
        return 'FIRST';
    }
    return "AFTER `{$order[$pos - 1]}`";
}

function indexDef(string $name, array $idx): string
{
    $cols = implode('`, `', $idx['columns']);
    if ($name === 'PRIMARY') {
        return "PRIMARY KEY (`{$cols}`)";
    }
    $type = $idx['non_unique'] ? 'INDEX' : 'UNIQUE INDEX';
    return "{$type} `{$name}` (`{$cols}`)";
}

function normalizeFkRule(string $rule): string
{
    // In MariaDB, RESTRICT and NO ACTION are functionally identical
    return $rule === 'NO ACTION' ? 'RESTRICT' : $rule;
}

function normalizeFk(array $fk): array
{
    $fk['update_rule'] = normalizeFkRule($fk['update_rule']);
    $fk['delete_rule'] = normalizeFkRule($fk['delete_rule']);
    return $fk;
}

/**
 * Maps each forward statement index to its corresponding reverse statement(s).
 *
 * Matching logic:
 * - SET FOREIGN_KEY_CHECKS: maps to opposite toggle
 * - CREATE TABLE `x`: reverse is DROP TABLE IF EXISTS `x`
 * - DROP TABLE IF EXISTS `x`: reverse is CREATE TABLE from rollback
 * - DROP FOREIGN KEY `x`: reverse re-adds the definition from the current database
 * - ADD CONSTRAINT `x` FOREIGN KEY: reverse is DROP FOREIGN KEY `x`
 * - ALTER TABLE `x` ...: matched to ALTER TABLE `x` ... in rollback
 */
function buildReverseMap(array $forward, array $reverse, array $currentFks): array
{
    $map = [];

    // Group reverse statements by table name for lookup
    $reverseByTable = [];
    foreach ($reverse as $ri => $rstmt) {
        $table = extractTableName($rstmt);
        if ($table !== null) {
            $reverseByTable[$table][] = $rstmt;
        }
    }

    foreach ($forward as $fi => $fstmt) {
        $upper = strtoupper(trim($fstmt));

        // FK check toggles: reverse is the opposite
        if (str_starts_with($upper, 'SET FOREIGN_KEY_CHECKS')) {
            // Don't map these — handled explicitly during revert
            continue;
        }

        $table = extractTableName($fstmt);
        if ($table === null) {
            continue;
        }

        // CREATE TABLE → DROP TABLE
        if (preg_match('/^CREATE\s+TABLE/i', $fstmt)) {
            $map[$fi] = ["DROP TABLE IF EXISTS `{$table}`;"];
            continue;
        }

        // DROP TABLE → find CREATE TABLE in reverse
        if (preg_match('/^DROP\s+TABLE/i', $fstmt)) {
            foreach ($reverse as $rstmt) {
                if (preg_match('/^CREATE\s+TABLE/i', $rstmt) && extractTableName($rstmt) === $table) {
                    $map[$fi] = [$rstmt];
                    break;
                }
            }
            continue;
        }

        if (preg_match('/^ALTER\s+TABLE\s+`[^`]+`\s+DROP\s+FOREIGN\s+KEY\s+`([^`]+)`/i', $fstmt, $m)) {
            if (isset($currentFks[$table][$m[1]])) {
                $map[$fi] = ["ALTER TABLE `{$table}` ADD " . foreignKeyDef($m[1], $currentFks[$table][$m[1]]) . ";"];
            }
            continue;
        }

        if (preg_match('/^ALTER\s+TABLE\s+`[^`]+`\s+ADD\s+CONSTRAINT\s+`([^`]+)`\s+FOREIGN\s+KEY/i', $fstmt, $m)) {
            $map[$fi] = ["ALTER TABLE `{$table}` DROP FOREIGN KEY `{$m[1]}`;"];
            continue;
        }

        // ALTER TABLE: find matching reverse ALTER for same table
        if (preg_match('/^ALTER\s+TABLE/i', $fstmt) && isset($reverseByTable[$table])) {
            $matched = matchAlterReverse($fstmt, $reverseByTable[$table]);
            if ($matched) {
                $map[$fi] = $matched;
            }
        }
    }

    return $map;
}

function extractTableName(string $stmt): ?string
{
    // Match CREATE TABLE `name`, DROP TABLE ... `name`, ALTER TABLE `name`
    if (preg_match('/(?:CREATE|DROP|ALTER)\s+TABLE\s+(?:IF\s+(?:NOT\s+)?EXISTS\s+)?`([^`]+)`/i', $stmt, $m)) {
        return $m[1];
    }
    return null;
}

function matchAlterReverse(string $forward, array $reverseStmts): ?array
{
    // ADD COLUMN `x` → DROP COLUMN `x`
    if (preg_match('/ADD\s+COLUMN\s+`([^`]+)`/i', $forward, $m)) {
        $col = $m[1];
        foreach ($reverseStmts as $r) {
            if (preg_match('/DROP\s+COLUMN\s+`' . preg_quote($col, '/') . '`/i', $r)) {
                return [$r];
            }
        }
        return null;
    }

    // DROP COLUMN `x` → ADD COLUMN `x`
    if (preg_match('/DROP\s+COLUMN\s+`([^`]+)`/i', $forward, $m)) {
        $col = $m[1];
        foreach ($reverseStmts as $r) {
            if (preg_match('/ADD\s+COLUMN\s+`' . preg_quote($col, '/') . '`/i', $r)) {
                return [$r];
            }
        }
        return null;
    }

    // MODIFY COLUMN `x` → MODIFY COLUMN `x` (reverse has the old definition)
    if (preg_match('/MODIFY\s+COLUMN\s+`([^`]+)`/i', $forward, $m)) {
        $col = $m[1];
        foreach ($reverseStmts as $r) {
            if (preg_match('/MODIFY\s+COLUMN\s+`' . preg_quote($col, '/') . '`/i', $r)) {
                return [$r];
            }
        }
        return null;
    }

    // ADD PRIMARY KEY → DROP PRIMARY KEY
    if (preg_match('/ADD\s+PRIMARY\s+KEY/i', $forward)) {
        foreach ($reverseStmts as $r) {
            if (preg_match('/DROP\s+PRIMARY\s+KEY/i', $r)) {
                return [$r];
            }
        }
        return null;
    }

    // DROP PRIMARY KEY → ADD PRIMARY KEY
    if (preg_match('/DROP\s+PRIMARY\s+KEY/i', $forward)) {
        foreach ($reverseStmts as $r) {
            if (preg_match('/ADD\s+PRIMARY\s+KEY/i', $r)) {
                return [$r];
            }
        }
        return null;
    }

    // ADD [UNIQUE] INDEX `x` → DROP INDEX `x`
    if (preg_match('/ADD\s+(?:UNIQUE\s+)?INDEX\s+`([^`]+)`/i', $forward, $m)) {
        $idx = $m[1];
        foreach ($reverseStmts as $r) {
            if (preg_match('/DROP\s+INDEX\s+`' . preg_quote($idx, '/') . '`/i', $r)) {
                return [$r];
            }
        }
        return null;
    }

    // DROP INDEX `x` → ADD INDEX `x`
    if (preg_match('/DROP\s+INDEX\s+`([^`]+)`/i', $forward, $m)) {
        $idx = $m[1];
        foreach ($reverseStmts as $r) {
            if (preg_match('/ADD\s+(?:UNIQUE\s+)?INDEX\s+`' . preg_quote($idx, '/') . '`/i', $r)) {
                return [$r];
            }
        }
        return null;
    }

    // ENGINE/COLLATE changes → reverse ENGINE/COLLATE
    if (preg_match('/^\s*ALTER\s+TABLE\s+`[^`]+`\s+(ENGINE|COLLATE)/i', $forward)) {
        foreach ($reverseStmts as $r) {
            if (preg_match('/^\s*ALTER\s+TABLE\s+`[^`]+`\s+(ENGINE|COLLATE)/i', $r)) {
                return [$r];
            }
        }
        return null;
    }

    return null;
}

function buildDdl(
    PDO $pdo,
    string $srcDb,
    string $tgtDb,
    array $srcTables,
    array $tgtTables,
    array $srcAllCols,
    array $tgtAllCols,
    array $srcAllIdx,
    array $tgtAllIdx,
    array $srcAllFks,
    array $tgtAllFks,
    bool $noDropTable,
    bool $noDropColumn
): array {
    $ddl = [];
    $deferredFks = [];
    $ddl[] = "SET FOREIGN_KEY_CHECKS = 0;";
    $ddl[] = "";

    $newTables = array_diff(array_keys($tgtTables), array_keys($srcTables));
    $droppedTables = array_diff(array_keys($srcTables), array_keys($tgtTables));
    $commonTables = array_intersect(array_keys($srcTables), array_keys($tgtTables));

    // New tables: strip FKs from CREATE TABLE, defer them to the end
    foreach ($newTables as $table) {
        [$createDdl, $fkStmts] = getCreateTable($pdo, $tgtDb, $table);
        $ddl[] = "-- New table: {$table}";
        $ddl[] = $createDdl . ";";
        $ddl[] = "";
        if ($fkStmts) {
            $deferredFks = array_merge($deferredFks, $fkStmts);
        }
    }

    if (!$noDropTable) {
        foreach ($droppedTables as $table) {
            $ddl[] = "-- Dropped table: {$table}";
            $ddl[] = "DROP TABLE IF EXISTS `{$table}`;";
            $ddl[] = "";
        }
    }

    $changedCols = [];
    foreach ($commonTables as $table) {
        foreach ($srcAllCols[$table] ?? [] as $col => $def) {
            $tgtDef = $tgtAllCols[$table][$col] ?? null;
            if ($tgtDef ? columnChanged($def, $tgtDef) : !$noDropColumn) {
                $changedCols[strtolower("{$table}.{$col}")] = true;
            }
        }
    }

    // The server rejects changes to a column used by a foreign key, on either side of it and even
    // with FOREIGN_KEY_CHECKS = 0, so affected keys go before any column change and return at the end
    $fkDrops = [];
    foreach ($srcAllFks as $table => $fks) {
        if (!$noDropTable && in_array($table, $droppedTables, true)) {
            continue;
        }
        $isCommon = isset($srcTables[$table], $tgtTables[$table]);
        foreach ($fks as $name => $fk) {
            $tgtFk = $isCommon ? ($tgtAllFks[$table][$name] ?? null) : null;
            $removed = $isCommon && !$tgtFk && !$noDropColumn;
            $differs = $tgtFk && normalizeFk($fk) !== normalizeFk($tgtFk);
            if (!$removed && !$differs && !foreignKeyUsesColumn($table, $fk, $changedCols)) {
                continue;
            }
            $fkDrops[] = "ALTER TABLE `{$table}` DROP FOREIGN KEY `{$name}`;";
            if (!$removed) {
                $deferredFks[] = "ALTER TABLE `{$table}` ADD " . foreignKeyDef($name, $tgtFk ?? $fk) . ";";
            }
        }
    }
    if ($fkDrops) {
        $ddl[] = "-- Foreign keys dropped before column changes";
        $ddl = array_merge($ddl, $fkDrops);
        $ddl[] = "";
    }

    foreach ($commonTables as $table) {
        $tableDdl = [];

        $optionsDiff = compareTableOptions($srcTables[$table], $tgtTables[$table]);
        if ($optionsDiff) {
            $tableDdl[] = "ALTER TABLE `{$table}` {$optionsDiff};";
        }

        $newFks = array_diff(array_keys($tgtAllFks[$table] ?? []), array_keys($srcAllFks[$table] ?? []));

        $srcCols = $srcAllCols[$table] ?? [];
        $tgtCols = $tgtAllCols[$table] ?? [];
        $newCols = array_diff(array_keys($tgtCols), array_keys($srcCols));
        $dropCols = array_diff(array_keys($srcCols), array_keys($tgtCols));
        $commonCols = array_intersect(array_keys($srcCols), array_keys($tgtCols));
        $tgtColOrder = array_keys($tgtCols);

        if (!$noDropColumn) {
            foreach ($dropCols as $col) {
                $tableDdl[] = "ALTER TABLE `{$table}` DROP COLUMN `{$col}`;";
            }
        }
        $modifiedCols = array_filter($commonCols, fn($col) => columnChanged($srcCols[$col], $tgtCols[$col]));
        if (($newCols || $modifiedCols) && needsDynamicRowFormat($srcTables[$table], $tgtTables[$table])) {
            $tableDdl[] = "ALTER TABLE `{$table}` ROW_FORMAT=DYNAMIC;";
        }
        foreach ($newCols as $col) {
            $after = getAfterClause($col, $tgtColOrder);
            $tableDdl[] = "ALTER TABLE `{$table}` ADD COLUMN " . columnDef($tgtCols[$col]) . " {$after};";
        }
        foreach ($modifiedCols as $col) {
            $tableDdl[] = "ALTER TABLE `{$table}` MODIFY COLUMN " . columnDef($tgtCols[$col]) . ";";
        }

        $srcIdx = $srcAllIdx[$table] ?? [];
        $tgtIdx = $tgtAllIdx[$table] ?? [];
        $newIdx = array_diff(array_keys($tgtIdx), array_keys($srcIdx));
        $dropIdx = array_diff(array_keys($srcIdx), array_keys($tgtIdx));
        $commonIdx = array_intersect(array_keys($srcIdx), array_keys($tgtIdx));

        foreach ($commonIdx as $idx) {
            if ($srcIdx[$idx] !== $tgtIdx[$idx]) {
                if ($idx === 'PRIMARY') {
                    $tableDdl[] = "ALTER TABLE `{$table}` DROP PRIMARY KEY;";
                } else {
                    $tableDdl[] = "ALTER TABLE `{$table}` DROP INDEX `{$idx}`;";
                }
                $tableDdl[] = "ALTER TABLE `{$table}` ADD " . indexDef($idx, $tgtIdx[$idx]) . ";";
            }
        }
        if (!$noDropColumn) {
            foreach ($dropIdx as $idx) {
                if ($idx === 'PRIMARY') {
                    $tableDdl[] = "ALTER TABLE `{$table}` DROP PRIMARY KEY;";
                } else {
                    $tableDdl[] = "ALTER TABLE `{$table}` DROP INDEX `{$idx}`;";
                }
            }
        }
        foreach ($newIdx as $idx) {
            $tableDdl[] = "ALTER TABLE `{$table}` ADD " . indexDef($idx, $tgtIdx[$idx]) . ";";
        }

        // Defer new FK additions to the end
        foreach ($newFks as $fk) {
            $deferredFks[] = "ALTER TABLE `{$table}` ADD " . foreignKeyDef($fk, $tgtAllFks[$table][$fk]) . ";";
        }

        if ($tableDdl) {
            $ddl[] = "-- Altered table: {$table}";
            $ddl = array_merge($ddl, $tableDdl);
            $ddl[] = "";
        }
    }

    // Add all deferred FK constraints at the end
    if ($deferredFks) {
        $ddl[] = "-- Deferred foreign key constraints";
        $ddl = array_merge($ddl, $deferredFks);
        $ddl[] = "";
    }

    $ddl[] = "SET FOREIGN_KEY_CHECKS = 1;";
    return $ddl;
}

function foreignKeyUsesColumn(string $table, array $fk, array $changedCols): bool
{
    foreach ($fk['columns'] as $i => $col) {
        if (isset($changedCols[strtolower("{$table}.{$col}")])
            || isset($changedCols[strtolower("{$fk['ref_table']}.{$fk['ref_columns'][$i]}")])) {
            return true;
        }
    }
    return false;
}

function foreignKeyDef(string $name, array $fk): string
{
    $fk = normalizeFk($fk);
    $cols = implode('`, `', $fk['columns']);
    $refCols = implode('`, `', $fk['ref_columns']);
    $def = "CONSTRAINT `{$name}` FOREIGN KEY (`{$cols}`) REFERENCES `{$fk['ref_table']}` (`{$refCols}`)";
    if ($fk['update_rule'] !== 'RESTRICT') {
        $def .= " ON UPDATE {$fk['update_rule']}";
    }
    if ($fk['delete_rule'] !== 'RESTRICT') {
        $def .= " ON DELETE {$fk['delete_rule']}";
    }
    return $def;
}