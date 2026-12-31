import com.sun.source.tree.CompilationUnitTree;
import com.sun.source.tree.IdentifierTree;
import com.sun.source.tree.ImportTree;
import com.sun.source.tree.LiteralTree;
import com.sun.source.tree.Tree;
import com.sun.source.util.JavacTask;
import com.sun.source.util.SourcePositions;
import com.sun.source.util.TreeScanner;
import com.sun.source.util.Trees;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.URI;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.TreeMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.ToolProvider;

/**
 * Formats the files changed by an upstream merge in one run. Works on any machine with JDK 17 or newer.
 *
 * <pre>
 * java tools/RapikanKode.java            files changed by the merge in progress, or by the last merge commit
 * java tools/RapikanKode.java --cek      same files, only report what would change
 * java tools/RapikanKode.java --semua    every source file in the repository
 * java tools/RapikanKode.java src/surat  the given files or folders
 * </pre>
 *
 * All source files: trims trailing whitespace and collapses consecutive blank rows into one.
 * Java files: also sorts imports and removes unused, duplicate, java.lang and same-package imports.
 * Java text blocks and static texts in jrxml files keep their content.
 */
public class RapikanKode {
    private static final int BLANK_ROWS = 1;
    private static final long STACK_SIZE = 512L * 1024 * 1024;
    private static final Set<String> EXTENSIONS = Set.of("java", "php", "form", "jrxml", "js", "ts", "css", "scss", "less", "html", "htm", "sql", "xml", "json", "yml", "yaml", "kt", "kts", "pas", "py", "sh", "bat");
    private static final Pattern EXCLUDED = Pattern.compile("(^|/)(vendor|node_modules|plugins|build|dist|nbproject|phpqrcode|tcpdf|bridging-adamlabs)/|\\.min\\.\\w+$");
    private static final Pattern STATIC_TEXT = Pattern.compile("<text>\\s*<!\\[CDATA\\[.*?]]>", Pattern.DOTALL);
    private static final Pattern DOC_COMMENT = Pattern.compile("/\\*\\*.*?\\*/", Pattern.DOTALL);
    private static final Pattern DOC_REFERENCE = Pattern.compile("(?:\\{@(?:link|linkplain|value)|@(?:see|throws|exception))\\s+([^\\s}]+(?:\\([^)]*\\))?)");
    private static final Pattern WORD = Pattern.compile("\\w+");

    private record Import(String name, boolean isStatic, int start, int end) {
        String qualifier() {
            return name.substring(0, name.lastIndexOf('.'));
        }

        String member() {
            return name.substring(name.lastIndexOf('.') + 1);
        }

        String line() {
            return (isStatic ? "import static " : "import ") + name + ";";
        }
    }

    private record Result(String path, boolean changed, String detail, String warning) {
    }

    private record Parsed(CompilationUnitTree unit, SourcePositions positions, String error) {
    }

    public static void main(String[] args) throws Exception {
        boolean checkOnly = false;
        boolean all = false;
        List<String> paths = new ArrayList<>();
        for (String arg : args) {
            switch (arg) {
                case "--cek" -> checkOnly = true;
                case "--semua" -> all = true;
                default -> {
                    if (arg.startsWith("--")) {
                        System.err.println("Unknown option: " + arg);
                        System.exit(2);
                    }
                    paths.add(Path.of(arg).toAbsolutePath().normalize().toString());
                }
            }
        }

        Path root = Path.of(git(Path.of("").toAbsolutePath(), "rev-parse", "--show-toplevel").get(0));
        List<String> files = selectFiles(root, all, paths);
        Set<String> unmerged = new HashSet<>(git(root, "diff", "--name-only", "-z", "--diff-filter=U"));

        boolean dryRun = checkOnly;
        ExecutorService pool = Executors.newFixedThreadPool(Math.max(1, Math.min(4, Runtime.getRuntime().availableProcessors() / 2)), task -> {
            Thread thread = new Thread(null, task, "rapikan", STACK_SIZE);
            thread.setDaemon(true);
            return thread;
        });
        List<Future<Result>> futures = new ArrayList<>();
        for (String file : files) {
            futures.add(pool.submit(() -> unmerged.contains(file) ? new Result(file, false, "", "still has merge conflicts, skipped") : process(root, file, dryRun)));
        }
        int changed = 0;
        int warnings = 0;
        for (Future<Result> future : futures) {
            Result result = future.get();
            if (result.changed()) {
                changed++;
                System.out.println((dryRun ? "would change " : "changed ") + result.path() + ": " + result.detail());
            }
            if (!result.warning().isEmpty()) {
                warnings++;
                System.out.println("WARNING " + result.path() + ": " + result.warning());
            }
        }
        pool.shutdown();
        System.out.println(files.size() + " files checked, " + changed + (dryRun ? " would change, " : " changed, ") + warnings + " warnings");
        if (dryRun && changed > 0) {
            System.exit(1);
        }
    }

    private static List<String> selectFiles(Path root, boolean all, List<String> paths) throws Exception {
        Set<String> names = new LinkedHashSet<>();
        if (!paths.isEmpty() || all) {
            List<String> command = new ArrayList<>(List.of("ls-files", "-z", "--cached", "--others", "--exclude-standard", "--"));
            command.addAll(paths);
            names.addAll(git(root, command.toArray(String[]::new)));
        } else {
            names.addAll(git(root, "diff", "--name-only", "-z", "--diff-filter=d", "HEAD"));
            boolean merging = Files.exists(root.resolve(git(root, "rev-parse", "--git-path", "MERGE_HEAD").get(0)));
            boolean lastIsMerge = git(root, "rev-list", "--parents", "-n", "1", "HEAD").get(0).split(" ").length > 2;
            if (!merging && lastIsMerge) {
                names.addAll(git(root, "diff", "--name-only", "-z", "--diff-filter=d", "HEAD^1", "HEAD"));
            }
        }
        return names.stream()
            .filter(name -> EXTENSIONS.contains(name.substring(name.lastIndexOf('.') + 1).toLowerCase()))
            .filter(name -> !EXCLUDED.matcher(name).find())
            .filter(name -> Files.isRegularFile(root.resolve(name)))
            .sorted()
            .toList();
    }

    private static List<String> git(Path directory, String... args) throws IOException, InterruptedException {
        List<String> command = new ArrayList<>(List.of("git", "-c", "core.quotepath=false"));
        command.addAll(Arrays.asList(args));
        Process process = new ProcessBuilder(command).directory(directory.toFile()).redirectError(ProcessBuilder.Redirect.INHERIT).start();
        process.getOutputStream().close();
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        process.getInputStream().transferTo(output);
        if (process.waitFor() != 0) {
            throw new IOException("git " + String.join(" ", args) + " failed");
        }
        return Arrays.stream(output.toString(StandardCharsets.UTF_8).split("[\0\r\n]")).filter(line -> !line.isEmpty()).toList();
    }

    private static Result process(Path root, String name, boolean dryRun) throws IOException {
        Path file = root.resolve(name);
        byte[] bytes = Files.readAllBytes(file);
        Charset charset = StandardCharsets.UTF_8;
        String raw;
        try {
            raw = charset.newDecoder().decode(ByteBuffer.wrap(bytes)).toString();
        } catch (CharacterCodingException e) {
            charset = StandardCharsets.ISO_8859_1;
            raw = new String(bytes, charset);
        }
        String source = raw.replace("\r\n", "\n");
        boolean crlf = (raw.length() - source.length()) * 2L > source.chars().filter(c -> c == '\n').count();
        if (Pattern.compile("^(<{7}|>{7}) ", Pattern.MULTILINE).matcher(source).find()) {
            return new Result(name, false, "", "contains conflict markers, skipped");
        }

        List<String> details = new ArrayList<>();
        String warning = "";
        List<int[]> keep = new ArrayList<>();
        String text = source;
        if (name.endsWith(".java")) {
            Parsed parsed = parse(text);
            if (parsed.error().isEmpty()) {
                String fixed = fixImports(root, name, text, parsed, details);
                if (fixed == null) {
                    warning = "comments between imports, imports skipped";
                } else {
                    text = fixed;
                }
                if (text.contains("\"\"\"")) {
                    keep = textBlocks(parse(text));
                }
            } else if (text.contains("\"\"\"")) {
                return new Result(name, false, "", "does not parse, skipped (" + parsed.error() + ")");
            } else {
                warning = "does not parse, imports skipped (" + parsed.error() + ")";
            }
        } else if (name.endsWith(".jrxml")) {
            Matcher staticText = STATIC_TEXT.matcher(text);
            while (staticText.find()) {
                keep.add(new int[] {staticText.start(), staticText.end()});
            }
        }
        text = fixWhitespace(text, keep, details);
        if (text.equals(source)) {
            return new Result(name, false, "", warning);
        }
        if (!dryRun) {
            Files.write(file, (crlf ? text.replace("\n", "\r\n") : text).getBytes(charset));
        }
        return new Result(name, true, String.join(", ", details), warning);
    }

    private static Parsed parse(String text) throws IOException {
        Parsed parsed = parse(text, List.of("-proc:none"));
        if (parsed.error().isEmpty()) {
            return parsed;
        }
        Parsed older = parse(text, List.of("-proc:none", "--release", "9"));
        return older.error().isEmpty() ? older : parsed;
    }

    private static Parsed parse(String text, List<String> options) throws IOException {
        JavaCompiler compiler = ToolProvider.getSystemJavaCompiler();
        DiagnosticCollector<JavaFileObject> diagnostics = new DiagnosticCollector<>();
        JavaFileObject object = new SimpleJavaFileObject(URI.create("string:///Source.java"), JavaFileObject.Kind.SOURCE) {
            @Override
            public CharSequence getCharContent(boolean ignoreEncodingErrors) {
                return text;
            }
        };
        JavacTask task = (JavacTask) compiler.getTask(null, null, diagnostics, options, null, List.of(object));
        CompilationUnitTree unit = task.parse().iterator().next();
        String error = diagnostics.getDiagnostics().stream()
            .filter(diagnostic -> Diagnostic.Kind.ERROR == diagnostic.getKind())
            .map(diagnostic -> "line " + diagnostic.getLineNumber() + ": " + diagnostic.getMessage(null))
            .findFirst()
            .orElse("");
        return new Parsed(unit, Trees.instance(task).getSourcePositions(), error);
    }

    private static List<int[]> textBlocks(Parsed parsed) {
        List<int[]> ranges = new ArrayList<>();
        new TreeScanner<Void, Void>() {
            @Override
            public Void visitLiteral(LiteralTree node, Void unused) {
                if (Tree.Kind.STRING_LITERAL == node.getKind()) {
                    ranges.add(new int[] {(int) parsed.positions().getStartPosition(parsed.unit(), node), (int) parsed.positions().getEndPosition(parsed.unit(), node)});
                }
                return null;
            }
        }.scan(parsed.unit(), null);
        return ranges;
    }

    private static String fixImports(Path root, String name, String text, Parsed parsed, List<String> details) {
        CompilationUnitTree unit = parsed.unit();
        List<Import> imports = new ArrayList<>();
        for (ImportTree tree : unit.getImports()) {
            int start = (int) parsed.positions().getStartPosition(unit, tree);
            int end = (int) parsed.positions().getEndPosition(unit, tree);
            imports.add(new Import(tree.getQualifiedIdentifier().toString(), tree.isStatic(), start, end));
        }
        if (imports.isEmpty()) {
            return text;
        }

        int blockStart = text.lastIndexOf('\n', imports.get(0).start()) + 1;
        Import last = imports.get(imports.size() - 1);
        int blockEnd = text.indexOf('\n', last.end());
        blockEnd = blockEnd < 0 ? text.length() : blockEnd;
        StringBuilder rest = new StringBuilder();
        int position = blockStart;
        for (Import item : imports) {
            rest.append(text, position, item.start());
            position = item.end();
        }
        rest.append(text, position, blockEnd);
        if (!rest.toString().replace(";", "").isBlank()) {
            return null;
        }

        Set<String> used = usedNames(unit, text);
        String packageName = unit.getPackageName() == null ? "" : unit.getPackageName().toString();
        List<String> wildcards = imports.stream().filter(item -> !item.isStatic() && "*".equals(item.member())).map(Import::qualifier).toList();
        TreeMap<String, String> kept = new TreeMap<>();
        int unused = 0;
        int implicit = 0;
        for (Import item : imports) {
            boolean wildcard = "*".equals(item.member());
            if (!item.isStatic() && (item.qualifier().equals(packageName) || ("java.lang".equals(item.qualifier()) && (wildcard || !isShadowed(root, name, packageName, wildcards, item.member()))))) {
                implicit++;
            } else if (!wildcard && !used.contains(item.member())) {
                unused++;
            } else {
                kept.put(item.isStatic() ? item.name() + " " : item.name(), item.line());
            }
        }

        List<String> lines = new ArrayList<>(kept.values());
        if (text.substring(blockStart, blockEnd).stripTrailing().equals(String.join("\n", lines))) {
            return text;
        }
        int duplicates = imports.size() - unused - implicit - lines.size();
        if (unused > 0) {
            details.add(unused + " unused imports");
        }
        if (implicit > 0) {
            details.add(implicit + " java.lang/same-package imports");
        }
        if (duplicates > 0) {
            details.add(duplicates + " duplicate imports");
        }
        if (unused + implicit + duplicates == 0) {
            details.add("imports sorted");
        }
        String before = text.substring(0, blockStart);
        String after = text.substring(blockEnd);
        return lines.isEmpty() ? before.stripTrailing() + after : before + String.join("\n", lines) + after;
    }

    private static boolean isShadowed(Path root, String name, String packageName, List<String> wildcards, String member) {
        int depth = packageName.isEmpty() ? 0 : packageName.split("\\.").length;
        Path sourceRoot = root.resolve(name).getParent();
        if (Files.exists(sourceRoot.resolve(member + ".java"))) {
            return true;
        }
        for (int i = 0; i < depth; i++) {
            sourceRoot = sourceRoot.getParent();
        }
        for (String wildcard : wildcards) {
            if ("java.lang".equals(wildcard)) {
                continue;
            }
            if (Files.exists(sourceRoot.resolve(wildcard.replace('.', '/')).resolve(member + ".java"))) {
                return true;
            }
            try {
                Class.forName(wildcard + "." + member, false, ClassLoader.getPlatformClassLoader());
                return true;
            } catch (ClassNotFoundException | LinkageError e) {
                continue;
            }
        }
        return false;
    }

    private static Set<String> usedNames(CompilationUnitTree unit, String text) {
        Set<String> used = new HashSet<>();
        new TreeScanner<Void, Void>() {
            @Override
            public Void visitImport(ImportTree node, Void unused) {
                return null;
            }

            @Override
            public Void visitIdentifier(IdentifierTree node, Void unused) {
                used.add(node.getName().toString());
                return null;
            }
        }.scan(unit, null);
        Matcher comment = DOC_COMMENT.matcher(text);
        while (comment.find()) {
            Matcher reference = DOC_REFERENCE.matcher(comment.group());
            while (reference.find()) {
                Matcher word = WORD.matcher(reference.group(1));
                while (word.find()) {
                    used.add(word.group());
                }
            }
        }
        return used;
    }

    private static String fixWhitespace(String text, List<int[]> keep, List<String> details) {
        StringBuilder result = new StringBuilder(text.length());
        int trimmed = 0;
        int removed = 0;
        int blanks = -1;
        int start = 0;
        int range = 0;
        while (start <= text.length()) {
            int end = text.indexOf('\n', start);
            boolean lastLine = end < 0;
            end = lastLine ? text.length() : end;
            while (range < keep.size() && keep.get(range)[1] <= start) {
                range++;
            }
            boolean startsInside = range < keep.size() && keep.get(range)[0] < start;
            boolean endsInside = false;
            for (int i = range; i < keep.size() && keep.get(i)[0] < end; i++) {
                endsInside |= keep.get(i)[1] > end;
            }
            int stop = end;
            while (!endsInside && stop > start && (text.charAt(stop - 1) == ' ' || text.charAt(stop - 1) == '\t')) {
                stop--;
            }
            trimmed += stop < end ? 1 : 0;
            blanks = stop == start && !startsInside && !endsInside ? blanks + 1 : 0;
            if (blanks > BLANK_ROWS && !lastLine) {
                removed++;
            } else {
                result.append(text, start, stop);
                if (!lastLine) {
                    result.append('\n');
                }
            }
            start = end + 1;
        }
        if (trimmed > 0) {
            details.add(trimmed + " lines trimmed");
        }
        if (removed > 0) {
            details.add(removed + " blank rows");
        }
        return result.toString();
    }
}
