package kepegawaian;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import fungsi.WarnaTable;
import fungsi.akses;
import fungsi.batasInput;
import fungsi.koneksiDB;
import fungsi.sekuel;
import fungsi.validasi;
import java.awt.Color;
import java.awt.Component;
import java.awt.Cursor;
import java.awt.Dimension;
import java.awt.Font;
import java.awt.event.ItemEvent;
import java.awt.event.KeyAdapter;
import java.awt.event.KeyEvent;
import java.awt.event.MouseEvent;
import java.awt.event.WindowAdapter;
import java.awt.event.WindowEvent;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileWriter;
import java.nio.file.FileSystemException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.DayOfWeek;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.YearMonth;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Collectors;
import javax.swing.DefaultCellEditor;
import javax.swing.JComboBox;
import javax.swing.JDialog;
import javax.swing.JFileChooser;
import javax.swing.JOptionPane;
import javax.swing.JTable;
import javax.swing.RowSorter;
import javax.swing.SwingWorker;
import javax.swing.event.DocumentEvent;
import javax.swing.event.PopupMenuEvent;
import javax.swing.event.PopupMenuListener;
import javax.swing.event.TableModelEvent;
import javax.swing.filechooser.FileNameExtensionFilter;
import javax.swing.table.DefaultTableCellRenderer;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableColumn;
import javax.swing.table.TableRowSorter;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.CellType;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import smc.utils.ExcelSMC;
import widget.LookAndFeelSMC;

public final class DlgKehadiranSMC extends javax.swing.JDialog {
    private final DefaultTableModel tabMode, tabModeImport, tabModeScan, tabModeLog, tabModeScanImpor;
    private final Connection koneksi = koneksiDB.condb();
    private final sekuel Sequel = new sekuel();
    private final validasi Valid = new validasi();
    private final JFileChooser chooser = new JFileChooser();
    private final ObjectMapper mapper = new ObjectMapper();
    private final List<Pegawai> listImport = new ArrayList<>();
    private final List<Pegawai> listRekap = new ArrayList<>();
    private final List<ScanImpor> listScanImpor = new ArrayList<>();
    private final Set<LocalDate> hariLibur = new HashSet<>();
    private final Set<Integer> kolomMinggu = new HashSet<>();
    private final List<ScanFinger> scanDetail = new ArrayList<>();
    private volatile boolean ceksukses = false;

    private static final int KOLOM_TANGGAL_AWAL = 3;
    private static final int KOLOM_MODE = 3;
    private static final int KOLOM_MODE_IMPOR = 6;
    private static final int KOLOM_DIPAKAI_IMPOR = 7;
    private static final Color WARNA_TANPA_KETERANGAN = new Color(220, 20, 20);
    private static final Color WARNA_IZIN = new Color(30, 90, 200);
    private static final Color WARNA_NORMATIF = Color.BLACK;
    private static final Color WARNA_LIBUR = new Color(255, 190, 205);
    private static final Color WARNA_TIDAK_LENGKAP = new Color(255, 160, 40);
    private static final String JAM_KOSONG = "--:--";
    private static final String TANDA_TIDAK_LENGKAP = " /TL";
    private static final String TANDA_ABSEN = " /A";
    private static final String KETERANGAN_TANPA_MASUK = "tanpa scan masuk";
    private static final String KETERANGAN_BEBAS_SCANLOG = "bebas scanlog";
    private static final String KETERANGAN_DIKOREKSI = "dikoreksi";
    private static final String SUMBER_IMPORT = "Import scanlog fingerspot";
    private static final String SUMBER_MANUAL = "Input manual";
    private static final String MODE_MASUK = "Scan Masuk";
    private static final String MODE_PULANG = "Scan Pulang";
    private static final String MODE_BEBAS = "Masuk/Pulang";
    private static final String MODE_TAMBAHAN = "Tambahan";
    private static final String MODE_TERSIMPAN = "Tersimpan";
    private static final String TABLE_JADWAL_DINAS = "jadwal_pegawai_smc";
    private static final String TABLE_JADWAL_TAMBAHAN = "jadwal_tambahan_smc";
    private static final String JENIS_JADWAL = "Jadwal Tambahan";
    private static final String SHIFT_LEGACY_DEFAULT = "Pagi";
    private static final String[] KOLOM_REKAP = {"Wajib Masuk", "Cuti", "Izin", "Absen", "Total Kehadiran", "Terlambat"};
    private static final int[] LEBAR_KOLOM_REKAP = {75, 40, 40, 45, 95, 65};
    private static final int[] LEBAR_KOLOM_LOG = {100, 200, 80, 60, 60, 70, 120, 90};
    private static final int KOLOM_LOG_TANGGAL = 2;
    private static final int KOLOM_LOG_JAM = 3;
    private static final DateTimeFormatter FORMAT_TANGGAL = DateTimeFormatter.ofPattern("dd-MM-yyyy");
    private static final DateTimeFormatter FORMAT_JAM = DateTimeFormatter.ofPattern("HH:mm");
    private static final DateTimeFormatter FORMAT_KOLOM = DateTimeFormatter.ofPattern("dd/MM");
    private static final DateTimeFormatter FORMAT_SQL = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
    private static final DateTimeFormatter FORMAT_WAKTU_DRAFT = DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm");
    private static final DateTimeFormatter FORMAT_JAM_SCANLOG = DateTimeFormatter.ofPattern("H:mm[:ss]");
    private static final DateTimeFormatter[] FORMAT_TANGGAL_SCANLOG = {
        DateTimeFormatter.ofPattern("d/M/yyyy"),
        DateTimeFormatter.ofPattern("d-M-yyyy"),
        DateTimeFormatter.ofPattern("yyyy-M-d")
    };

    private int tglCutoff = 0;
    private int toleransi = 0;
    private int terlambat1 = 0;
    private int terlambat2 = 0;
    private boolean isLoading = false;
    private boolean detailTersimpan = false;
    private boolean detailDiubah = false;
    private LocalDate periodeAwal;
    private LocalDate periodeAkhir;
    private LocalDate importAwal;
    private LocalDate importAkhir;
    private boolean importDikoreksi = false;
    private final List<String> berkasSalinan = new ArrayList<>();
    private String importDepartemen = "";
    private String importStatusKerja = "";
    private LocalDate tanggalDetail;
    private Pegawai pegawaiDetail;
    private LocalDate kehadiranAwal;

    /**
     * Creates new form DlgBangsal
     *
     * @param parent
     * @param modal
     */
    public DlgKehadiranSMC(java.awt.Frame parent, boolean modal) {
        super(parent, modal);
        initComponents();

        tabMode = new DefaultTableModel() {
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex) {
                return false;
            }
        };

        tbKehadiran.setModel(tabMode);
        tbKehadiran.setPreferredScrollableViewportSize(new Dimension(500, 500));
        tbKehadiran.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);
        tbKehadiran.setDefaultRenderer(Object.class, new WarnaKehadiran());

        tabModeLog = new DefaultTableModel(null, new Object[] {"NIP", "Nama", "Tanggal", "Jam", "Mode", "Kode Shift", "Nama Shift", "Jadwal Shift"}) {
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex) {
                return false;
            }
        };

        tbLogPresensi.setModel(tabModeLog);
        tbLogPresensi.setPreferredScrollableViewportSize(new Dimension(500, 500));
        tbLogPresensi.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);
        tbLogPresensi.setDefaultRenderer(Object.class, new WarnaLogPresensi());

        for (int i = 0; i < LEBAR_KOLOM_LOG.length; i++) {
            tbLogPresensi.getColumnModel().getColumn(i).setPreferredWidth(LEBAR_KOLOM_LOG[i]);
        }

        ((TableRowSorter<?>) tbLogPresensi.getRowSorter()).setComparator(KOLOM_LOG_TANGGAL, Comparator.<Object, LocalDate>comparing(tanggal -> LocalDate.parse(tanggal.toString(), FORMAT_TANGGAL)));

        tabModeImport = new DefaultTableModel() {
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex) {
                return false;
            }
        };

        tbRekapFinger.setModel(tabModeImport);
        tbRekapFinger.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);
        tbRekapFinger.setCellSelectionEnabled(true);
        tbRekapFinger.getTableHeader().setReorderingAllowed(false);
        tbRekapFinger.setDefaultRenderer(Object.class, new WarnaRekapFinger());

        tabModeScan = new DefaultTableModel(null, new Object[] {
            "Tanggal", "Jam", "Mode Mesin", "Mode", "Dipakai Untuk"
        }) {
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex) {
                return KOLOM_MODE == colIndex;
            }
        };

        tabModeScan.addTableModelListener(e -> {
            if (!isLoading && TableModelEvent.UPDATE == e.getType() && KOLOM_MODE == e.getColumn() && 0 <= e.getFirstRow()) {
                ubahModeScan(e.getFirstRow());
            }
        });

        tbScanLog.setModel(tabModeScan);
        tbScanLog.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);
        tbScanLog.getTableHeader().setReorderingAllowed(false);
        for (int i = 0; i < tabModeScan.getColumnCount(); i++) {
            TableColumn column = tbScanLog.getColumnModel().getColumn(i);
            if (i == 0) {
                column.setPreferredWidth(80);
            } else if (i == 1) {
                column.setPreferredWidth(50);
            } else if (i == 2) {
                column.setPreferredWidth(85);
            } else if (i == 3) {
                column.setPreferredWidth(95);
                column.setCellEditor(new DefaultCellEditor(new JComboBox<>(new String[] {MODE_MASUK, MODE_PULANG, MODE_BEBAS})));
            } else if (i == 4) {
                column.setPreferredWidth(200);
            }
        }

        tabModeScanImpor = new DefaultTableModel(null, new Object[] {
            "Kode Shift", "NIP", "Nama", "Tanggal", "Jam", "Mode Mesin", "Mode", "Dipakai Untuk"
        }) {
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex) {
                return KOLOM_MODE_IMPOR == colIndex && rowIndex < listScanImpor.size() && !listScanImpor.get(rowIndex).pegawai.bebasScanlog;
            }
        };

        tabModeScanImpor.addTableModelListener(e -> {
            if (!isLoading && TableModelEvent.UPDATE == e.getType() && KOLOM_MODE_IMPOR == e.getColumn() && 0 <= e.getFirstRow()) {
                ubahModeScanImpor(e.getFirstRow());
            }
        });

        tbScanImpor.setModel(tabModeScanImpor);
        tbScanImpor.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);
        tbScanImpor.getTableHeader().setReorderingAllowed(false);
        int[] lebarScanImpor = {80, 90, 180, 80, 50, 100, 95, 200};
        for (int i = 0; i < lebarScanImpor.length; i++) {
            tbScanImpor.getColumnModel().getColumn(i).setPreferredWidth(lebarScanImpor[i]);
        }
        tbScanImpor.getColumnModel().getColumn(KOLOM_MODE_IMPOR).setCellEditor(new DefaultCellEditor(new JComboBox<>(new String[] {MODE_MASUK, MODE_PULANG, MODE_BEBAS})));
        tbScanImpor.setDefaultRenderer(Object.class, new WarnaTable());

        PopupScanImpor.addPopupMenuListener(new PopupMenuListener() {
            @Override
            public void popupMenuWillBecomeVisible(PopupMenuEvent e) {
                ScanImpor item = scanImporTerpilih();
                boolean bisaDiubah = null != item && !item.pegawai.bebasScanlog;

                ppKoreksiScanImpor.setEnabled(null != item);
                ppHapusScanImpor.setEnabled(bisaDiubah);
                ppPindahHariSebelumnyaImpor.setEnabled(bisaDiubah);
                ppPindahHariBerikutnyaImpor.setEnabled(bisaDiubah);
                ppPengajuanCutiImpor.setEnabled(null != item && akses.getpengajuan_cuti());
                ppPengajuanIzinImpor.setEnabled(null != item && akses.getpengajuan_izin_smc());
            }

            @Override
            public void popupMenuWillBecomeInvisible(PopupMenuEvent e) {
            }

            @Override
            public void popupMenuCanceled(PopupMenuEvent e) {
            }
        });

        TCariImpor.setDocument(new batasInput((int) 100).getKata(TCariImpor));
        tbScanLog.setDefaultRenderer(Object.class, new WarnaTable());
        tbScanLog.getSelectionModel().addListSelectionListener(e -> {
            if (!e.getValueIsAdjusting()) {
                ikutiScanTerpilih();
            }
        });

        TCari.setDocument(new batasInput((int) 100).getKata(TCari));
        Valid.LoadTahun(ThnCari);
        BlnCari.setSelectedIndex(LocalDate.now().getMonthValue() - 1);
    }

    /**
     * This method is called from within the constructor to initialize the form. WARNING: Do NOT modify this code. The content of this method is always regenerated by the Form Editor.
     */
    @SuppressWarnings("unchecked")
    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {

        PopupScanLog = new widget.PopupMenu();
        ppPindahHariSebelumnya = new widget.MenuItem();
        ppPindahHariBerikutnya = new widget.MenuItem();
        PopupRekapFinger = new widget.PopupMenu();
        ppKoreksiScan = new widget.MenuItem();
        ppPengajuanCuti = new widget.MenuItem();
        ppPengajuanIzin = new widget.MenuItem();
        PopupScanImpor = new widget.PopupMenu();
        ppKoreksiScanImpor = new widget.MenuItem();
        ppHapusScanImpor = new widget.MenuItem();
        ppPindahHariSebelumnyaImpor = new widget.MenuItem();
        ppPindahHariBerikutnyaImpor = new widget.MenuItem();
        ppPengajuanCutiImpor = new widget.MenuItem();
        ppPengajuanIzinImpor = new widget.MenuItem();
        WindowImportScanlogFingerspot = new javax.swing.JDialog();
        internalFrame2 = new widget.InternalFrame();
        panelatas1 = new widget.PanelBiasa();
        label14 = new widget.Label();
        LPeriodeImpor = new widget.Label();
        label15 = new widget.Label();
        LBerkas = new widget.Label();
        TabImpor = new widget.TabPane();
        Scroll1 = new widget.ScrollPane();
        tbRekapFinger = new widget.Table();
        Scroll3 = new widget.ScrollPane();
        tbScanImpor = new widget.Table();
        panelbawah1 = new widget.panelisi();
        BtnSimpanImpor = new widget.Button();
        BtnImportScanlog = new widget.Button();
        label23 = new widget.Label();
        TCariImpor = new widget.TextBox();
        BtnCariImpor = new widget.Button();
        CekSemuaImpor = new widget.CekBox();
        label16 = new widget.Label();
        LCountImpor = new widget.Label();
        BtnKeluarImpor = new widget.Button();
        WindowDetailLogPresensi = new javax.swing.JDialog();
        internalFrame3 = new widget.InternalFrame();
        panelatas2 = new widget.PanelBiasa();
        label17 = new widget.Label();
        LPegawaiDetail = new widget.Label();
        JenisDetail = new widget.ComboBox();
        label18 = new widget.Label();
        KdShiftDetail = new widget.TextBox();
        NmShiftDetail = new widget.TextBox();
        JamShiftDetail = new widget.TextBox();
        BtnShiftDetail = new widget.Button();
        label19 = new widget.Label();
        LStatusDetail = new widget.Label();
        label20 = new widget.Label();
        TglDatangDetail = new widget.Tanggal();
        cmbJamDatang = new widget.ComboBox();
        cmbMenitDatang = new widget.ComboBox();
        CekDatangDetail = new widget.CekBox();
        label21 = new widget.Label();
        TglPulangDetail = new widget.Tanggal();
        cmbJamPulang = new widget.ComboBox();
        cmbMenitPulang = new widget.ComboBox();
        CekPulangDetail = new widget.CekBox();
        label22 = new widget.Label();
        TglScanDetail = new widget.Tanggal();
        cmbJamScan = new widget.ComboBox();
        cmbMenitScan = new widget.ComboBox();
        cmbModeScan = new widget.ComboBox();
        BtnTambahScan = new widget.Button();
        Scroll2 = new widget.ScrollPane();
        tbScanLog = new widget.Table();
        panelbawah2 = new widget.panelisi();
        BtnTerapkan = new widget.Button();
        BtnResetDetail = new widget.Button();
        BtnHapusShift = new widget.Button();
        BtnHapusScan = new widget.Button();
        BtnSimpanDetail = new widget.Button();
        BtnKeluarDetail = new widget.Button();
        internalFrame1 = new widget.InternalFrame();
        TabKehadiran = new widget.TabPane();
        Scroll = new widget.ScrollPane();
        tbKehadiran = new widget.Table();
        ScrollLog = new widget.ScrollPane();
        tbLogPresensi = new widget.Table();
        jPanel1 = new javax.swing.JPanel();
        panelGlass7 = new widget.panelisi();
        label11 = new widget.Label();
        ThnCari = new widget.ComboBox();
        BlnCari = new widget.ComboBox();
        LPeriode = new widget.Label();
        label12 = new widget.Label();
        Departemen = new smc.ui.swing.ComboBoxSMC();
        label13 = new widget.Label();
        StatusKerja = new smc.ui.swing.ComboBoxSMC();
        panelGlass5 = new widget.panelisi();
        jLabel6 = new widget.Label();
        TCari = new widget.TextBox();
        BtnCari = new widget.Button();
        jLabel7 = new widget.Label();
        LCount = new widget.Label();
        BtnImport = new widget.Button();
        BtnPrint = new widget.Button();
        BtnAll = new widget.Button();
        BtnKeluar = new widget.Button();

        PopupScanLog.setName("PopupScanLog"); // NOI18N

        ppPindahHariSebelumnya.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppPindahHariSebelumnya.setText("Pindah ke Shift Hari Sebelumnya");
        ppPindahHariSebelumnya.setName("ppPindahHariSebelumnya"); // NOI18N
        ppPindahHariSebelumnya.setPreferredSize(new java.awt.Dimension(230, 26));
        ppPindahHariSebelumnya.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppPindahHariSebelumnyaActionPerformed(evt);
            }
        });
        PopupScanLog.add(ppPindahHariSebelumnya);

        ppPindahHariBerikutnya.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppPindahHariBerikutnya.setText("Pindah ke Shift Hari Berikutnya");
        ppPindahHariBerikutnya.setName("ppPindahHariBerikutnya"); // NOI18N
        ppPindahHariBerikutnya.setPreferredSize(new java.awt.Dimension(230, 26));
        ppPindahHariBerikutnya.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppPindahHariBerikutnyaActionPerformed(evt);
            }
        });
        PopupScanLog.add(ppPindahHariBerikutnya);

        PopupRekapFinger.setName("PopupRekapFinger"); // NOI18N

        ppKoreksiScan.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppKoreksiScan.setText("Koreksi Scan");
        ppKoreksiScan.setName("ppKoreksiScan"); // NOI18N
        ppKoreksiScan.setPreferredSize(new java.awt.Dimension(200, 26));
        ppKoreksiScan.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppKoreksiScanActionPerformed(evt);
            }
        });
        PopupRekapFinger.add(ppKoreksiScan);

        ppPengajuanCuti.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppPengajuanCuti.setText("Pengajuan Cuti");
        ppPengajuanCuti.setName("ppPengajuanCuti"); // NOI18N
        ppPengajuanCuti.setPreferredSize(new java.awt.Dimension(200, 26));
        ppPengajuanCuti.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppPengajuanCutiActionPerformed(evt);
            }
        });
        PopupRekapFinger.add(ppPengajuanCuti);

        ppPengajuanIzin.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppPengajuanIzin.setText("Pengajuan Izin");
        ppPengajuanIzin.setName("ppPengajuanIzin"); // NOI18N
        ppPengajuanIzin.setPreferredSize(new java.awt.Dimension(200, 26));
        ppPengajuanIzin.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppPengajuanIzinActionPerformed(evt);
            }
        });
        PopupRekapFinger.add(ppPengajuanIzin);

        PopupScanImpor.setName("PopupScanImpor"); // NOI18N

        ppKoreksiScanImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppKoreksiScanImpor.setText("Koreksi Scan");
        ppKoreksiScanImpor.setName("ppKoreksiScanImpor"); // NOI18N
        ppKoreksiScanImpor.setPreferredSize(new java.awt.Dimension(230, 26));
        ppKoreksiScanImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppKoreksiScanImporActionPerformed(evt);
            }
        });
        PopupScanImpor.add(ppKoreksiScanImpor);

        ppHapusScanImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppHapusScanImpor.setText("Hapus Scan");
        ppHapusScanImpor.setName("ppHapusScanImpor"); // NOI18N
        ppHapusScanImpor.setPreferredSize(new java.awt.Dimension(230, 26));
        ppHapusScanImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppHapusScanImporActionPerformed(evt);
            }
        });
        PopupScanImpor.add(ppHapusScanImpor);

        ppPindahHariSebelumnyaImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppPindahHariSebelumnyaImpor.setText("Pindah ke Shift Hari Sebelumnya");
        ppPindahHariSebelumnyaImpor.setName("ppPindahHariSebelumnyaImpor"); // NOI18N
        ppPindahHariSebelumnyaImpor.setPreferredSize(new java.awt.Dimension(230, 26));
        ppPindahHariSebelumnyaImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppPindahHariSebelumnyaImporActionPerformed(evt);
            }
        });
        PopupScanImpor.add(ppPindahHariSebelumnyaImpor);

        ppPindahHariBerikutnyaImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppPindahHariBerikutnyaImpor.setText("Pindah ke Shift Hari Berikutnya");
        ppPindahHariBerikutnyaImpor.setName("ppPindahHariBerikutnyaImpor"); // NOI18N
        ppPindahHariBerikutnyaImpor.setPreferredSize(new java.awt.Dimension(230, 26));
        ppPindahHariBerikutnyaImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppPindahHariBerikutnyaImporActionPerformed(evt);
            }
        });
        PopupScanImpor.add(ppPindahHariBerikutnyaImpor);

        ppPengajuanCutiImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppPengajuanCutiImpor.setText("Pengajuan Cuti");
        ppPengajuanCutiImpor.setName("ppPengajuanCutiImpor"); // NOI18N
        ppPengajuanCutiImpor.setPreferredSize(new java.awt.Dimension(230, 26));
        ppPengajuanCutiImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppPengajuanCutiImporActionPerformed(evt);
            }
        });
        PopupScanImpor.add(ppPengajuanCutiImpor);

        ppPengajuanIzinImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppPengajuanIzinImpor.setText("Pengajuan Izin");
        ppPengajuanIzinImpor.setName("ppPengajuanIzinImpor"); // NOI18N
        ppPengajuanIzinImpor.setPreferredSize(new java.awt.Dimension(230, 26));
        ppPengajuanIzinImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppPengajuanIzinImporActionPerformed(evt);
            }
        });
        PopupScanImpor.add(ppPengajuanIzinImpor);

        WindowImportScanlogFingerspot.setModalityType(java.awt.Dialog.ModalityType.APPLICATION_MODAL);
        WindowImportScanlogFingerspot.setName("WindowImportScanlogFingerspot"); // NOI18N
        WindowImportScanlogFingerspot.setUndecorated(true);
        WindowImportScanlogFingerspot.setResizable(false);

        internalFrame2.setBorder(javax.swing.BorderFactory.createTitledBorder(javax.swing.BorderFactory.createLineBorder(new java.awt.Color(240, 245, 235)), "::[ Import Scanlog Fingerspot ]::", javax.swing.border.TitledBorder.DEFAULT_JUSTIFICATION, javax.swing.border.TitledBorder.DEFAULT_POSITION, new java.awt.Font("Tahoma", 0, 11), new java.awt.Color(50, 50, 50))); // NOI18N
        internalFrame2.setName("internalFrame2"); // NOI18N
        internalFrame2.setLayout(new java.awt.BorderLayout());

        panelatas1.setName("panelatas1"); // NOI18N
        panelatas1.setPreferredSize(new java.awt.Dimension(44, 43));
        panelatas1.setLayout(null);

        label14.setText("Periode :");
        label14.setName("label14"); // NOI18N
        label14.setPreferredSize(new java.awt.Dimension(60, 23));
        panelatas1.add(label14);
        label14.setBounds(0, 10, 60, 23);

        LPeriodeImpor.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        LPeriodeImpor.setText("-");
        LPeriodeImpor.setName("LPeriodeImpor"); // NOI18N
        LPeriodeImpor.setPreferredSize(new java.awt.Dimension(190, 23));
        panelatas1.add(LPeriodeImpor);
        LPeriodeImpor.setBounds(63, 10, 190, 23);

        label15.setText("Berkas :");
        label15.setName("label15"); // NOI18N
        label15.setPreferredSize(new java.awt.Dimension(50, 23));
        panelatas1.add(label15);
        label15.setBounds(256, 10, 50, 23);

        LBerkas.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        LBerkas.setText("-");
        LBerkas.setName("LBerkas"); // NOI18N
        LBerkas.setPreferredSize(new java.awt.Dimension(450, 23));
        panelatas1.add(LBerkas);
        LBerkas.setBounds(309, 10, 450, 23);

        internalFrame2.add(panelatas1, java.awt.BorderLayout.PAGE_START);

        TabImpor.setFont(new java.awt.Font("Tahoma", 0, 11)); // NOI18N
        TabImpor.setName("TabImpor"); // NOI18N
        TabImpor.addChangeListener(new javax.swing.event.ChangeListener() {
            public void stateChanged(javax.swing.event.ChangeEvent evt) {
                TabImporStateChanged(evt);
            }
        });

        Scroll1.setName("Scroll1"); // NOI18N
        Scroll1.setOpaque(true);

        tbRekapFinger.setToolTipText("<html>\nKlik 2x/tekan spasi pada kolom tanggal untuk melihat detail scanlog<br />\nKlik kanan pada kolom tanggal untuk koreksi scan, pengajuan cuti, atau pengajuan izin<br />\nIsi kolom tanggal: [kode shift] scan masuk - scan pulang, \"--:--\" apabila tidak ada<br /><br />\nKeterangan warna kolom<br />\n- Merah: Tanpa keterangan atau pengajuan izin/cuti/sakit tidak disetujui<br />\n- Biru: Izin<br />\n- Kuning: Cuti/sakit<br />\n- Hitam: Izin normatif<br />\n- Cyan: Tidak ada jadwal dinas<br />\n- Merah muda: Hari minggu/libur<br />\n- Oranye: Perlu dikoreksi, tidak ikut disimpan dan tetap berada di draft<br />\n[kode shift] Tersimpan: presensi sudah disimpan dan dikeluarkan dari import<br />\n</html>"); // NOI18N
        tbRekapFinger.setName("tbRekapFinger"); // NOI18N
        tbRekapFinger.addMouseListener(new java.awt.event.MouseAdapter() {
            public void mouseClicked(java.awt.event.MouseEvent evt) {
                tbRekapFingerMouseClicked(evt);
            }
            public void mousePressed(java.awt.event.MouseEvent evt) {
                tbRekapFingerMousePressed(evt);
            }
            public void mouseReleased(java.awt.event.MouseEvent evt) {
                tbRekapFingerMouseReleased(evt);
            }
        });
        tbRekapFinger.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                tbRekapFingerKeyPressed(evt);
            }
        });
        Scroll1.setViewportView(tbRekapFinger);

        TabImpor.addTab("Rekap Scanlog", Scroll1);

        Scroll3.setName("Scroll3"); // NOI18N
        Scroll3.setOpaque(true);

        tbScanImpor.setToolTipText("<html>\nSeluruh scan hasil import, urut kode shift, NIK, tanggal, dan jam<br />\nUbah kolom mode untuk mengoreksi scan masuk/pulang<br />\nKlik 2x/tekan spasi untuk koreksi scan pada tanggal tersebut<br />\nKlik kanan untuk hapus/pindah scan, pengajuan cuti, atau pengajuan izin<br />\n</html>"); // NOI18N
        tbScanImpor.setComponentPopupMenu(PopupScanImpor);
        tbScanImpor.setName("tbScanImpor"); // NOI18N
        tbScanImpor.addMouseListener(new java.awt.event.MouseAdapter() {
            public void mouseClicked(java.awt.event.MouseEvent evt) {
                tbScanImporMouseClicked(evt);
            }
        });
        tbScanImpor.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                tbScanImporKeyPressed(evt);
            }
        });
        Scroll3.setViewportView(tbScanImpor);

        TabImpor.addTab("Detail Scanlog", Scroll3);

        internalFrame2.add(TabImpor, java.awt.BorderLayout.CENTER);

        panelbawah1.setName("panelbawah1"); // NOI18N
        panelbawah1.setPreferredSize(new java.awt.Dimension(44, 55));
        panelbawah1.setLayout(new java.awt.FlowLayout(java.awt.FlowLayout.LEFT, 5, 9));

        BtnSimpanImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/save-16x16.png"))); // NOI18N
        BtnSimpanImpor.setMnemonic('S');
        BtnSimpanImpor.setText("Simpan");
        BtnSimpanImpor.setToolTipText("Alt+S");
        BtnSimpanImpor.setName("BtnSimpanImpor"); // NOI18N
        BtnSimpanImpor.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnSimpanImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnSimpanImporActionPerformed(evt);
            }
        });
        panelbawah1.add(BtnSimpanImpor);

        BtnImportScanlog.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/file-edit-16x16.png"))); // NOI18N
        BtnImportScanlog.setMnemonic('I');
        BtnImportScanlog.setText("Import");
        BtnImportScanlog.setToolTipText("Alt+I");
        BtnImportScanlog.setName("BtnImportScanlog"); // NOI18N
        BtnImportScanlog.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnImportScanlog.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnImportScanlogActionPerformed(evt);
            }
        });
        panelbawah1.add(BtnImportScanlog);

        label23.setText("Key Word :");
        label23.setName("label23"); // NOI18N
        label23.setPreferredSize(new java.awt.Dimension(66, 23));
        panelbawah1.add(label23);

        TCariImpor.setToolTipText("Rekap: NIK/nama, Detail Scanlog: NIK/nama/tanggal (dd-mm-yyyy)/jam/mode/kode shift, pisahkan dengan spasi");
        TCariImpor.setName("TCariImpor"); // NOI18N
        TCariImpor.setPreferredSize(new java.awt.Dimension(195, 23));
        TCariImpor.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                TCariImporKeyPressed(evt);
            }
        });
        panelbawah1.add(TCariImpor);

        BtnCariImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/accept.png"))); // NOI18N
        BtnCariImpor.setMnemonic('1');
        BtnCariImpor.setToolTipText("Alt+1");
        BtnCariImpor.setName("BtnCariImpor"); // NOI18N
        BtnCariImpor.setPreferredSize(new java.awt.Dimension(28, 23));
        BtnCariImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnCariImporActionPerformed(evt);
            }
        });
        panelbawah1.add(BtnCariImpor);

        CekSemuaImpor.setText("Tampilkan Semua");
        CekSemuaImpor.setToolTipText("Centang untuk menampilkan semua pegawai di rekap, biarkan kosong untuk menampilkan pegawai yang masih perlu dikoreksi saja");
        CekSemuaImpor.setName("CekSemuaImpor"); // NOI18N
        CekSemuaImpor.setPreferredSize(new java.awt.Dimension(115, 23));
        CekSemuaImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                CekSemuaImporActionPerformed(evt);
            }
        });
        panelbawah1.add(CekSemuaImpor);

        label16.setText("Record :");
        label16.setName("label16"); // NOI18N
        label16.setPreferredSize(new java.awt.Dimension(57, 23));
        panelbawah1.add(label16);

        LCountImpor.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        LCountImpor.setText("0");
        LCountImpor.setName("LCountImpor"); // NOI18N
        LCountImpor.setPreferredSize(new java.awt.Dimension(55, 23));
        panelbawah1.add(LCountImpor);

        BtnKeluarImpor.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/exit.png"))); // NOI18N
        BtnKeluarImpor.setMnemonic('K');
        BtnKeluarImpor.setText("Keluar");
        BtnKeluarImpor.setToolTipText("Alt+K");
        BtnKeluarImpor.setName("BtnKeluarImpor"); // NOI18N
        BtnKeluarImpor.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnKeluarImpor.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnKeluarImporActionPerformed(evt);
            }
        });
        panelbawah1.add(BtnKeluarImpor);

        internalFrame2.add(panelbawah1, java.awt.BorderLayout.PAGE_END);

        WindowImportScanlogFingerspot.getContentPane().add(internalFrame2, java.awt.BorderLayout.CENTER);

        WindowDetailLogPresensi.setModalityType(java.awt.Dialog.ModalityType.APPLICATION_MODAL);
        WindowDetailLogPresensi.setName("WindowDetailLogPresensi"); // NOI18N
        WindowDetailLogPresensi.setUndecorated(true);
        WindowDetailLogPresensi.setResizable(false);

        internalFrame3.setBorder(javax.swing.BorderFactory.createTitledBorder(javax.swing.BorderFactory.createLineBorder(new java.awt.Color(50, 50, 50)), "::[ Detail Scan Log ]::", javax.swing.border.TitledBorder.DEFAULT_JUSTIFICATION, javax.swing.border.TitledBorder.DEFAULT_POSITION, new java.awt.Font("Tahoma", 0, 11), new java.awt.Color(50, 50, 50))); // NOI18N
        internalFrame3.setName("internalFrame3"); // NOI18N
        internalFrame3.setLayout(new java.awt.BorderLayout());

        panelatas2.setName("panelatas2"); // NOI18N
        panelatas2.setPreferredSize(new java.awt.Dimension(44, 193));
        panelatas2.setLayout(null);

        label17.setText("Pegawai :");
        label17.setName("label17"); // NOI18N
        label17.setPreferredSize(new java.awt.Dimension(75, 23));
        panelatas2.add(label17);
        label17.setBounds(0, 10, 75, 23);

        LPegawaiDetail.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        LPegawaiDetail.setText("-");
        LPegawaiDetail.setName("LPegawaiDetail"); // NOI18N
        LPegawaiDetail.setPreferredSize(new java.awt.Dimension(340, 23));
        panelatas2.add(LPegawaiDetail);
        LPegawaiDetail.setBounds(78, 10, 340, 23);

        JenisDetail.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "Jadwal Dinas", "Jadwal Tambahan" }));
        JenisDetail.setToolTipText("Pilih jadwal yang ingin dilihat atau dikoreksi");
        JenisDetail.setName("JenisDetail"); // NOI18N
        JenisDetail.setPreferredSize(new java.awt.Dimension(127, 23));
        JenisDetail.addItemListener(new java.awt.event.ItemListener() {
            public void itemStateChanged(java.awt.event.ItemEvent evt) {
                JenisDetailItemStateChanged(evt);
            }
        });
        panelatas2.add(JenisDetail);
        JenisDetail.setBounds(421, 10, 127, 23);

        label18.setText("Shift :");
        label18.setName("label18"); // NOI18N
        label18.setPreferredSize(new java.awt.Dimension(75, 23));
        panelatas2.add(label18);
        label18.setBounds(0, 40, 75, 23);

        KdShiftDetail.setEditable(false);
        KdShiftDetail.setName("KdShiftDetail"); // NOI18N
        KdShiftDetail.setPreferredSize(new java.awt.Dimension(50, 23));
        panelatas2.add(KdShiftDetail);
        KdShiftDetail.setBounds(78, 40, 50, 23);

        NmShiftDetail.setEditable(false);
        NmShiftDetail.setName("NmShiftDetail"); // NOI18N
        NmShiftDetail.setPreferredSize(new java.awt.Dimension(303, 23));
        panelatas2.add(NmShiftDetail);
        NmShiftDetail.setBounds(131, 40, 303, 23);

        JamShiftDetail.setEditable(false);
        JamShiftDetail.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        JamShiftDetail.setName("JamShiftDetail"); // NOI18N
        JamShiftDetail.setPreferredSize(new java.awt.Dimension(80, 23));
        panelatas2.add(JamShiftDetail);
        JamShiftDetail.setBounds(437, 40, 80, 23);

        BtnShiftDetail.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/190.png"))); // NOI18N
        BtnShiftDetail.setMnemonic('1');
        BtnShiftDetail.setToolTipText("Alt+1, pilih shift yang seharusnya, jadwal diperbarui saat disimpan");
        BtnShiftDetail.setName("BtnShiftDetail"); // NOI18N
        BtnShiftDetail.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnShiftDetailActionPerformed(evt);
            }
        });
        panelatas2.add(BtnShiftDetail);
        BtnShiftDetail.setBounds(520, 40, 28, 23);

        label19.setText("Status :");
        label19.setName("label19"); // NOI18N
        label19.setPreferredSize(new java.awt.Dimension(50, 23));
        panelatas2.add(label19);
        label19.setBounds(0, 160, 75, 23);

        LStatusDetail.setBorder(javax.swing.BorderFactory.createEmptyBorder(4, 0, 0, 0));
        LStatusDetail.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        LStatusDetail.setText("-");
        LStatusDetail.setVerticalAlignment(javax.swing.SwingConstants.TOP);
        LStatusDetail.setName("LStatusDetail"); // NOI18N
        LStatusDetail.setPreferredSize(new java.awt.Dimension(164, 53));
        panelatas2.add(LStatusDetail);
        LStatusDetail.setBounds(78, 160, 409, 23);

        label20.setText("Jam Datang :");
        label20.setName("label20"); // NOI18N
        label20.setPreferredSize(new java.awt.Dimension(75, 23));
        panelatas2.add(label20);
        label20.setBounds(0, 70, 75, 23);

        TglDatangDetail.setForeground(new java.awt.Color(50, 70, 50));
        TglDatangDetail.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "16-12-2026" }));
        TglDatangDetail.setDisplayFormat("dd-MM-yyyy");
        TglDatangDetail.setName("TglDatangDetail"); // NOI18N
        TglDatangDetail.setOpaque(false);
        panelatas2.add(TglDatangDetail);
        TglDatangDetail.setBounds(78, 70, 90, 23);

        cmbJamDatang.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23" }));
        cmbJamDatang.setToolTipText("Jam koreksi");
        cmbJamDatang.setName("cmbJamDatang"); // NOI18N
        cmbJamDatang.setPreferredSize(new java.awt.Dimension(56, 23));
        panelatas2.add(cmbJamDatang);
        cmbJamDatang.setBounds(171, 70, 56, 23);

        cmbMenitDatang.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59" }));
        cmbMenitDatang.setToolTipText("Menit koreksi");
        cmbMenitDatang.setName("cmbMenitDatang"); // NOI18N
        cmbMenitDatang.setPreferredSize(new java.awt.Dimension(56, 23));
        panelatas2.add(cmbMenitDatang);
        cmbMenitDatang.setBounds(230, 70, 56, 23);

        CekDatangDetail.setText("Koreksi");
        CekDatangDetail.setToolTipText("Centang untuk mengoreksi jam datang, biarkan kosong untuk mengikuti scan log");
        CekDatangDetail.setName("CekDatangDetail"); // NOI18N
        CekDatangDetail.setPreferredSize(new java.awt.Dimension(80, 23));
        CekDatangDetail.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                CekDatangDetailActionPerformed(evt);
            }
        });
        panelatas2.add(CekDatangDetail);
        CekDatangDetail.setBounds(289, 70, 80, 23);

        label21.setText("Jam Pulang :");
        label21.setName("label21"); // NOI18N
        label21.setPreferredSize(new java.awt.Dimension(75, 23));
        panelatas2.add(label21);
        label21.setBounds(0, 100, 75, 23);

        TglPulangDetail.setForeground(new java.awt.Color(50, 70, 50));
        TglPulangDetail.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "16-12-2026" }));
        TglPulangDetail.setDisplayFormat("dd-MM-yyyy");
        TglPulangDetail.setName("TglPulangDetail"); // NOI18N
        TglPulangDetail.setOpaque(false);
        panelatas2.add(TglPulangDetail);
        TglPulangDetail.setBounds(78, 100, 90, 23);

        cmbJamPulang.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23" }));
        cmbJamPulang.setToolTipText("Jam koreksi");
        cmbJamPulang.setName("cmbJamPulang"); // NOI18N
        cmbJamPulang.setPreferredSize(new java.awt.Dimension(56, 23));
        panelatas2.add(cmbJamPulang);
        cmbJamPulang.setBounds(171, 100, 56, 23);

        cmbMenitPulang.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59" }));
        cmbMenitPulang.setToolTipText("Menit koreksi");
        cmbMenitPulang.setName("cmbMenitPulang"); // NOI18N
        cmbMenitPulang.setPreferredSize(new java.awt.Dimension(56, 23));
        panelatas2.add(cmbMenitPulang);
        cmbMenitPulang.setBounds(230, 100, 56, 23);

        CekPulangDetail.setText("Koreksi");
        CekPulangDetail.setToolTipText("Centang untuk mengoreksi jam pulang, biarkan kosong untuk mengikuti scan log");
        CekPulangDetail.setName("CekPulangDetail"); // NOI18N
        CekPulangDetail.setPreferredSize(new java.awt.Dimension(80, 23));
        CekPulangDetail.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                CekPulangDetailActionPerformed(evt);
            }
        });
        panelatas2.add(CekPulangDetail);
        CekPulangDetail.setBounds(289, 100, 80, 23);

        label22.setText("Tambah Scan :");
        label22.setName("label22"); // NOI18N
        label22.setPreferredSize(new java.awt.Dimension(75, 23));
        panelatas2.add(label22);
        label22.setBounds(0, 130, 75, 23);

        TglScanDetail.setForeground(new java.awt.Color(50, 70, 50));
        TglScanDetail.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "16-12-2026" }));
        TglScanDetail.setDisplayFormat("dd-MM-yyyy");
        TglScanDetail.setName("TglScanDetail"); // NOI18N
        TglScanDetail.setOpaque(false);
        panelatas2.add(TglScanDetail);
        TglScanDetail.setBounds(78, 130, 90, 23);

        cmbJamScan.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23" }));
        cmbJamScan.setToolTipText("Jam scan");
        cmbJamScan.setName("cmbJamScan"); // NOI18N
        cmbJamScan.setPreferredSize(new java.awt.Dimension(56, 23));
        panelatas2.add(cmbJamScan);
        cmbJamScan.setBounds(171, 130, 56, 23);

        cmbMenitScan.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59" }));
        cmbMenitScan.setToolTipText("Menit scan");
        cmbMenitScan.setName("cmbMenitScan"); // NOI18N
        cmbMenitScan.setPreferredSize(new java.awt.Dimension(56, 23));
        panelatas2.add(cmbMenitScan);
        cmbMenitScan.setBounds(230, 130, 56, 23);

        cmbModeScan.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "Scan Masuk", "Scan Pulang" }));
        cmbModeScan.setToolTipText("Mode scan");
        cmbModeScan.setName("cmbModeScan"); // NOI18N
        cmbModeScan.setPreferredSize(new java.awt.Dimension(95, 23));
        panelatas2.add(cmbModeScan);
        cmbModeScan.setBounds(289, 130, 95, 23);

        BtnTambahScan.setMnemonic('T');
        BtnTambahScan.setText("Tambah");
        BtnTambahScan.setToolTipText("Alt+T, tambahkan scan yang tidak tercatat mesin");
        BtnTambahScan.setName("BtnTambahScan"); // NOI18N
        BtnTambahScan.setPreferredSize(new java.awt.Dimension(100, 23));
        BtnTambahScan.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnTambahScanActionPerformed(evt);
            }
        });
        panelatas2.add(BtnTambahScan);
        BtnTambahScan.setBounds(387, 130, 100, 23);

        internalFrame3.add(panelatas2, java.awt.BorderLayout.PAGE_START);

        Scroll2.setName("Scroll2"); // NOI18N

        tbScanLog.setToolTipText("Ubah kolom mode untuk mengoreksi scan masuk/pulang, klik kanan untuk memindahkan scan ke shift hari sebelumnya/berikutnya"); // NOI18N
        tbScanLog.setComponentPopupMenu(PopupScanLog);
        tbScanLog.setName("tbScanLog"); // NOI18N
        Scroll2.setViewportView(tbScanLog);

        internalFrame3.add(Scroll2, java.awt.BorderLayout.CENTER);

        panelbawah2.setName("panelbawah2"); // NOI18N
        panelbawah2.setPreferredSize(new java.awt.Dimension(44, 55));
        panelbawah2.setLayout(new java.awt.FlowLayout(java.awt.FlowLayout.LEFT, 5, 9));

        BtnTerapkan.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/save-16x16.png"))); // NOI18N
        BtnTerapkan.setMnemonic('S');
        BtnTerapkan.setText("Terapkan");
        BtnTerapkan.setToolTipText("Alt+S");
        BtnTerapkan.setName("BtnTerapkan"); // NOI18N
        BtnTerapkan.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnTerapkan.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnTerapkanActionPerformed(evt);
            }
        });
        panelbawah2.add(BtnTerapkan);

        BtnResetDetail.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/refresh.png"))); // NOI18N
        BtnResetDetail.setMnemonic('R');
        BtnResetDetail.setText("Reset");
        BtnResetDetail.setToolTipText("Alt+R, kembalikan scan dan koreksi tanggal ini sesuai berkas scanlog");
        BtnResetDetail.setName("BtnResetDetail"); // NOI18N
        BtnResetDetail.setPreferredSize(new java.awt.Dimension(90, 30));
        BtnResetDetail.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnResetDetailActionPerformed(evt);
            }
        });
        panelbawah2.add(BtnResetDetail);

        BtnHapusShift.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/stop_f2.png"))); // NOI18N
        BtnHapusShift.setMnemonic('H');
        BtnHapusShift.setText("Hapus Shift");
        BtnHapusShift.setToolTipText("Alt+H, hapus shift ini dari jadwal saat disimpan");
        BtnHapusShift.setName("BtnHapusShift"); // NOI18N
        BtnHapusShift.setPreferredSize(new java.awt.Dimension(110, 30));
        BtnHapusShift.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnHapusShiftActionPerformed(evt);
            }
        });
        panelbawah2.add(BtnHapusShift);

        BtnHapusScan.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/stop_f2.png"))); // NOI18N
        BtnHapusScan.setMnemonic('N');
        BtnHapusScan.setText("Hapus Scan");
        BtnHapusScan.setToolTipText("Alt+N, hapus scan yang dipilih, scan mesin diabaikan sampai scanlog diimpor ulang");
        BtnHapusScan.setName("BtnHapusScan"); // NOI18N
        BtnHapusScan.setPreferredSize(new java.awt.Dimension(110, 30));
        BtnHapusScan.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnHapusScanActionPerformed(evt);
            }
        });
        panelbawah2.add(BtnHapusScan);

        BtnSimpanDetail.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/save-16x16.png"))); // NOI18N
        BtnSimpanDetail.setMnemonic('P');
        BtnSimpanDetail.setText("Simpan");
        BtnSimpanDetail.setToolTipText("Alt+P, simpan presensi tanggal ini");
        BtnSimpanDetail.setName("BtnSimpanDetail"); // NOI18N
        BtnSimpanDetail.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnSimpanDetail.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnSimpanDetailActionPerformed(evt);
            }
        });
        panelbawah2.add(BtnSimpanDetail);

        BtnKeluarDetail.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/exit.png"))); // NOI18N
        BtnKeluarDetail.setMnemonic('K');
        BtnKeluarDetail.setText("Keluar");
        BtnKeluarDetail.setToolTipText("Alt+K");
        BtnKeluarDetail.setName("BtnKeluarDetail"); // NOI18N
        BtnKeluarDetail.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnKeluarDetail.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnKeluarDetailActionPerformed(evt);
            }
        });
        panelbawah2.add(BtnKeluarDetail);

        internalFrame3.add(panelbawah2, java.awt.BorderLayout.PAGE_END);

        WindowDetailLogPresensi.getContentPane().add(internalFrame3, java.awt.BorderLayout.CENTER);

        setDefaultCloseOperation(javax.swing.WindowConstants.DISPOSE_ON_CLOSE);
        setIconImage(null);
        setIconImages(null);
        setUndecorated(true);
        setResizable(false);
        addWindowListener(new java.awt.event.WindowAdapter() {
            public void windowOpened(java.awt.event.WindowEvent evt) {
                formWindowOpened(evt);
            }
        });

        internalFrame1.setBorder(javax.swing.BorderFactory.createTitledBorder(javax.swing.BorderFactory.createLineBorder(new java.awt.Color(240, 245, 235)), "::[ Rekap Kehadiran ]::", javax.swing.border.TitledBorder.DEFAULT_JUSTIFICATION, javax.swing.border.TitledBorder.DEFAULT_POSITION, new java.awt.Font("Tahoma", 0, 11), new java.awt.Color(50, 50, 50))); // NOI18N
        internalFrame1.setFont(new java.awt.Font("Tahoma", 0, 12)); // NOI18N
        internalFrame1.setName("internalFrame1"); // NOI18N
        internalFrame1.setLayout(new java.awt.BorderLayout(1, 1));

        TabKehadiran.setFont(new java.awt.Font("Tahoma", 0, 11)); // NOI18N
        TabKehadiran.setName("TabKehadiran"); // NOI18N
        TabKehadiran.addChangeListener(new javax.swing.event.ChangeListener() {
            public void stateChanged(javax.swing.event.ChangeEvent evt) {
                TabKehadiranStateChanged(evt);
            }
        });

        Scroll.setName("Scroll"); // NOI18N
        Scroll.setOpaque(true);

        tbKehadiran.setToolTipText("<html>\nKlik 2x/tekan spasi pada kolom tanggal berjadwal untuk melihat detail dan mengoreksi presensi<br />\nIsi kolom tanggal: kode shift diikuti tanda<br /><br />\nKeterangan tanda<br />\n- /TL: Scan tidak lengkap<br />\n- /A: Tidak ada presensi<br />\n- /C: Cuti<br />\n- /I: Izin<br />\n</html>"); // NOI18N
        tbKehadiran.setAutoCreateRowSorter(true);
        tbKehadiran.setName("tbKehadiran"); // NOI18N
        tbKehadiran.addMouseListener(new java.awt.event.MouseAdapter() {
            public void mouseClicked(java.awt.event.MouseEvent evt) {
                tbKehadiranMouseClicked(evt);
            }
        });
        tbKehadiran.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                tbKehadiranKeyPressed(evt);
            }
        });
        Scroll.setViewportView(tbKehadiran);

        TabKehadiran.addTab("Rekap Kehadiran", Scroll);

        ScrollLog.setName("ScrollLog"); // NOI18N
        ScrollLog.setOpaque(true);

        tbLogPresensi.setAutoCreateRowSorter(true);
        tbLogPresensi.setToolTipText("Klik judul kolom untuk mengurutkan per pegawai atau per tanggal, kolom pencarian juga menerima tanggal (dd-mm-yyyy)");
        tbLogPresensi.setName("tbLogPresensi"); // NOI18N
        ScrollLog.setViewportView(tbLogPresensi);

        TabKehadiran.addTab("Detail Scanlog", ScrollLog);

        internalFrame1.add(TabKehadiran, java.awt.BorderLayout.CENTER);

        jPanel1.setName("jPanel1"); // NOI18N
        jPanel1.setOpaque(false);
        jPanel1.setLayout(new java.awt.BorderLayout(1, 1));

        panelGlass7.setName("panelGlass7"); // NOI18N
        panelGlass7.setPreferredSize(new java.awt.Dimension(44, 44));
        panelGlass7.setLayout(new java.awt.FlowLayout(java.awt.FlowLayout.LEFT, 5, 9));

        label11.setText("Tahun & Bulan :");
        label11.setName("label11"); // NOI18N
        label11.setPreferredSize(new java.awt.Dimension(90, 23));
        panelGlass7.add(label11);

        ThnCari.setName("ThnCari"); // NOI18N
        ThnCari.setPreferredSize(new java.awt.Dimension(80, 23));
        ThnCari.addItemListener(new java.awt.event.ItemListener() {
            public void itemStateChanged(java.awt.event.ItemEvent evt) {
                ThnCariItemStateChanged(evt);
            }
        });
        panelGlass7.add(ThnCari);

        BlnCari.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12" }));
        BlnCari.setName("BlnCari"); // NOI18N
        BlnCari.setPreferredSize(new java.awt.Dimension(62, 23));
        BlnCari.addItemListener(new java.awt.event.ItemListener() {
            public void itemStateChanged(java.awt.event.ItemEvent evt) {
                BlnCariItemStateChanged(evt);
            }
        });
        panelGlass7.add(BlnCari);

        LPeriode.setText("Periode : -");
        LPeriode.setName("LPeriode"); // NOI18N
        LPeriode.setPreferredSize(new java.awt.Dimension(190, 23));
        panelGlass7.add(LPeriode);

        label12.setText("Departemen :");
        label12.setName("label12"); // NOI18N
        label12.setPreferredSize(new java.awt.Dimension(80, 23));
        panelGlass7.add(label12);

        Departemen.setName("Departemen"); // NOI18N
        panelGlass7.add(Departemen);

        label13.setText("Status Kerja :");
        label13.setName("label13"); // NOI18N
        label13.setPreferredSize(new java.awt.Dimension(80, 23));
        panelGlass7.add(label13);

        StatusKerja.setName("StatusKerja"); // NOI18N
        panelGlass7.add(StatusKerja);

        jPanel1.add(panelGlass7, java.awt.BorderLayout.PAGE_START);

        panelGlass5.setName("panelGlass5"); // NOI18N
        panelGlass5.setPreferredSize(new java.awt.Dimension(55, 55));
        panelGlass5.setLayout(new java.awt.FlowLayout(java.awt.FlowLayout.LEFT, 5, 9));

        jLabel6.setText("Key Word :");
        jLabel6.setName("jLabel6"); // NOI18N
        jLabel6.setPreferredSize(new java.awt.Dimension(66, 23));
        jLabel6.setRequestFocusEnabled(false);
        panelGlass5.add(jLabel6);

        TCari.setName("TCari"); // NOI18N
        TCari.setPreferredSize(new java.awt.Dimension(195, 23));
        TCari.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                TCariKeyPressed(evt);
            }
        });
        panelGlass5.add(TCari);

        BtnCari.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/accept.png"))); // NOI18N
        BtnCari.setMnemonic('1');
        BtnCari.setToolTipText("Alt+1");
        BtnCari.setName("BtnCari"); // NOI18N
        BtnCari.setPreferredSize(new java.awt.Dimension(28, 23));
        BtnCari.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnCariActionPerformed(evt);
            }
        });
        BtnCari.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnCariKeyPressed(evt);
            }
        });
        panelGlass5.add(BtnCari);

        jLabel7.setText("Record :");
        jLabel7.setName("jLabel7"); // NOI18N
        jLabel7.setPreferredSize(new java.awt.Dimension(57, 23));
        panelGlass5.add(jLabel7);

        LCount.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        LCount.setText("0");
        LCount.setName("LCount"); // NOI18N
        LCount.setPreferredSize(new java.awt.Dimension(55, 23));
        panelGlass5.add(LCount);

        BtnImport.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/file-edit-16x16.png"))); // NOI18N
        BtnImport.setMnemonic('I');
        BtnImport.setText("Import");
        BtnImport.setToolTipText("Alt+I");
        BtnImport.setName("BtnImport"); // NOI18N
        BtnImport.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnImport.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnImportActionPerformed(evt);
            }
        });
        BtnImport.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnImportKeyPressed(evt);
            }
        });
        panelGlass5.add(BtnImport);

        BtnPrint.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/b_print.png"))); // NOI18N
        BtnPrint.setMnemonic('T');
        BtnPrint.setText("Cetak");
        BtnPrint.setToolTipText("Alt+T");
        BtnPrint.setName("BtnPrint"); // NOI18N
        BtnPrint.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnPrint.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnPrintActionPerformed(evt);
            }
        });
        BtnPrint.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnPrintKeyPressed(evt);
            }
        });
        panelGlass5.add(BtnPrint);

        BtnAll.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/Search-16x16.png"))); // NOI18N
        BtnAll.setMnemonic('m');
        BtnAll.setText("Semua");
        BtnAll.setToolTipText("Alt+m");
        BtnAll.setName("BtnAll"); // NOI18N
        BtnAll.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnAll.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnAllActionPerformed(evt);
            }
        });
        BtnAll.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnAllKeyPressed(evt);
            }
        });
        panelGlass5.add(BtnAll);

        BtnKeluar.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/exit.png"))); // NOI18N
        BtnKeluar.setMnemonic('K');
        BtnKeluar.setText("Keluar");
        BtnKeluar.setToolTipText("Alt+K");
        BtnKeluar.setName("BtnKeluar"); // NOI18N
        BtnKeluar.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnKeluar.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnKeluarActionPerformed(evt);
            }
        });
        BtnKeluar.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnKeluarKeyPressed(evt);
            }
        });
        panelGlass5.add(BtnKeluar);

        jPanel1.add(panelGlass5, java.awt.BorderLayout.CENTER);

        internalFrame1.add(jPanel1, java.awt.BorderLayout.PAGE_END);

        getContentPane().add(internalFrame1, java.awt.BorderLayout.CENTER);

        pack();
    }// </editor-fold>//GEN-END:initComponents

    private void BtnKeluarActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnKeluarActionPerformed
        dispose();
    }//GEN-LAST:event_BtnKeluarActionPerformed

    private void BtnKeluarKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnKeluarKeyPressed
        if (evt.getKeyCode() == KeyEvent.VK_SPACE) {
            dispose();
        } else {
            Valid.pindah(evt, BtnAll, TCari);
        }
    }//GEN-LAST:event_BtnKeluarKeyPressed

    private void TCariKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_TCariKeyPressed
        if (evt.getKeyCode() == KeyEvent.VK_ENTER) {
            BtnCariActionPerformed(null);
        } else if (evt.getKeyCode() == KeyEvent.VK_PAGE_DOWN) {
            BtnCari.requestFocus();
        } else if (evt.getKeyCode() == KeyEvent.VK_PAGE_UP) {
            BtnKeluar.requestFocus();
        }
    }//GEN-LAST:event_TCariKeyPressed

    private void BtnCariActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariActionPerformed
        tampil();
    }//GEN-LAST:event_BtnCariActionPerformed

    private void BtnCariKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariKeyPressed
        if (evt.getKeyCode() == KeyEvent.VK_SPACE) {
            BtnCariActionPerformed(null);
        } else {
            Valid.pindah(evt, TCari, BtnAll);
        }
    }//GEN-LAST:event_BtnCariKeyPressed

    private void BtnAllActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnAllActionPerformed
        TCari.setText("");
        Departemen.setSelectedItem("Semua");
        StatusKerja.setSelectedItem("Semua");
        tampil();
    }//GEN-LAST:event_BtnAllActionPerformed

    private void BtnAllKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnAllKeyPressed
        if (evt.getKeyCode() == KeyEvent.VK_SPACE) {
            TCari.setText("");
            tampil();
        } else {
            Valid.pindah(evt, TCari, BtnAll);
        }
    }//GEN-LAST:event_BtnAllKeyPressed

    private void BtnPrintActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnPrintActionPerformed
        if (ceksukses) {
            JOptionPane.showMessageDialog(null, "Proses loading data belum selesai, silahkan tunggu hingga proses loading selesai..!!", "Peringatan", JOptionPane.WARNING_MESSAGE);
            return;
        }

        if (tabMode.getRowCount() == 0) {
            JOptionPane.showMessageDialog(null, "Maaf, data sudah habis. Tidak ada data yang bisa anda print..!!");
            TCari.requestFocus();
        } else if (tabMode.getRowCount() != 0) {
            this.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));
            try {
                try (BufferedWriter bw = new BufferedWriter(new FileWriter(new File("file2.css")))) {
                    bw.write(".isi td{border-right: 1px solid #e2e7dd;font: 8.5px tahoma;height:12px;border-bottom: 1px solid #e2e7dd;background: #ffffff;color:#323232;}.head td{border-right: 1px solid #777777;font: 8.5px tahoma;height:10px;border-bottom: 1px solid #e2e7dd;background: #ffffff;color:#323232;}.isi a{text-decoration:none;color:#8b9b95;padding:0 0 0 0px;font-family: Tahoma;font-size: 8.5px;}.isi2 td{font: 8.5px tahoma;height:12px;background: #ffffff;color:#323232;}.isi3 td{border-right: 1px solid #e2e7dd;font: 8.5px tahoma;height:12px;border-top: 1px solid #e2e7dd;background: #ffffff;color:#323232;}.isi4 td{font: 11px tahoma;height:12px;border-top: 1px solid #e2e7dd;background: #ffffff;color:#323232;}");
                    bw.flush();
                }
                String pilihan = (String) JOptionPane.showInputDialog(null, "Silahkan pilih laporan..!", "Pilihan Cetak", JOptionPane.QUESTION_MESSAGE, null, new Object[] {
                    "Laporan 1 (HTML)", "Laporan 2 (WPS)", "Laporan 3 (CSV)", "Laporan 4 (XLSX)"}, "Laporan 4 (XLSX)");
                switch (pilihan) {
                    case "Laporan 1 (HTML)":
                        Valid.exportHtmlSmc("Hadir.html", "Rekap Kehadiran Pegawai " + LPeriode.getText(), tbKehadiran);
                        break;
                    case "Laporan 2 (WPS)":
                        Valid.exportWPSSmc("Hadir.wps", "Rekap Kehadiran Pegawai " + LPeriode.getText(), tbKehadiran);
                        break;
                    case "Laporan 3 (CSV)":
                        Valid.exportCSVSmc("Hadir.csv", tbKehadiran);
                        break;
                    case "Laporan 4 (XLSX)":
                        Valid.exportXlsxSmc("Hadir.xlsx", tbKehadiran);
                        break;
                }
            } catch (Exception e) {
                System.out.println("Notifikasi : " + e);
            }
            this.setCursor(Cursor.getDefaultCursor());
        }
    }//GEN-LAST:event_BtnPrintActionPerformed

    private void BtnPrintKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnPrintKeyPressed
        if (evt.getKeyCode() == KeyEvent.VK_SPACE) {
            BtnPrintActionPerformed(null);
        } else {
            Valid.pindah(evt, BtnPrint, BtnAll);
        }
    }//GEN-LAST:event_BtnPrintKeyPressed

    private void formWindowOpened(java.awt.event.WindowEvent evt) {//GEN-FIRST:event_formWindowOpened
        loadCombo();
        loadCutoff();
        tampilPeriode();
        prepareKehadiran();
        if (koneksiDB.CARICEPAT().equals("aktif")) {
            TCari.getDocument().addDocumentListener(new javax.swing.event.DocumentListener() {
                @Override
                public void insertUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        tampil();
                    }
                }

                @Override
                public void removeUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        tampil();
                    }
                }

                @Override
                public void changedUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        tampil();
                    }
                }
            });
        }
    }//GEN-LAST:event_formWindowOpened

    private void ThnCariItemStateChanged(java.awt.event.ItemEvent evt) {//GEN-FIRST:event_ThnCariItemStateChanged
        if (java.awt.event.ItemEvent.SELECTED != evt.getStateChange()) {
            return;
        }
        tampilPeriode();
    }//GEN-LAST:event_ThnCariItemStateChanged

    private void BlnCariItemStateChanged(java.awt.event.ItemEvent evt) {//GEN-FIRST:event_BlnCariItemStateChanged
        if (java.awt.event.ItemEvent.SELECTED != evt.getStateChange()) {
            return;
        }
        tampilPeriode();
    }//GEN-LAST:event_BlnCariItemStateChanged

    private void BtnImportActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnImportActionPerformed
        JsonNode draft = listImport.isEmpty() ? bacaDraft() : null;
        if (!listImport.isEmpty() || null != draft) {
            String ringkasan = listImport.isEmpty()
                ? draft.path("berkas").asText() + "\nPeriode " + LocalDate.parse(draft.path("awal").asText()).format(FORMAT_TANGGAL) + " s.d. " + LocalDate.parse(draft.path("akhir").asText()).format(FORMAT_TANGGAL) +
                    ", terakhir diubah " + LocalDateTime.parse(draft.path("diubah").asText()).format(FORMAT_WAKTU_DRAFT)
                : LBerkas.getText() + "\nPeriode " + importAwal.format(FORMAT_TANGGAL) + " s.d. " + importAkhir.format(FORMAT_TANGGAL);

            int pilihan = JOptionPane.showOptionDialog(this,
                "Import scanlog " + ringkasan + " sebelumnya belum selesai, lanjutkan draft atau import scanlog baru?\nImport scanlog baru akan menghapus draft sebelumnya.",
                "Import Scanlog", JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE, null, new Object[] {"Lanjutkan Draft", "Import Scanlog"}, "Lanjutkan Draft");

            if (0 == pilihan) {
                if (!listImport.isEmpty() || lanjutkanDraft(draft)) {
                    tampilWindowImport();
                }

                return;
            }

            if (1 != pilihan) {
                return;
            }
        }

        List<File> berkas = pilihScanlog(this);
        if (berkas.isEmpty() || !importScanlog(berkas)) {
            return;
        }

        tampilWindowImport();
    }//GEN-LAST:event_BtnImportActionPerformed

    private void BtnImportKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnImportKeyPressed
        if (evt.getKeyCode() == KeyEvent.VK_SPACE) {
            BtnImportActionPerformed(null);
        } else {
            Valid.pindah(evt, BtnCari, BtnPrint);
        }
    }//GEN-LAST:event_BtnImportKeyPressed

    private void BtnImportScanlogActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnImportScanlogActionPerformed
        if (importDikoreksi && JOptionPane.YES_OPTION != JOptionPane.showConfirmDialog(WindowImportScanlogFingerspot,
            "Hasil import saat ini belum disimpan, apabila mengimport scanlog baru akan menghapus hasil saat ini.\nTetap lanjutkan?",
            "Konfirmasi", JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE)) {
            return;
        }

        List<File> berkas = pilihScanlog(WindowImportScanlogFingerspot);
        if (!berkas.isEmpty()) {
            importScanlog(berkas);
        }
    }//GEN-LAST:event_BtnImportScanlogActionPerformed

    private void BtnSimpanImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnSimpanImporActionPerformed
        if (listImport.isEmpty()) {
            JOptionPane.showMessageDialog(WindowImportScanlogFingerspot, "Tabel masih kosong..!!", "Peringatan", JOptionPane.WARNING_MESSAGE);
            return;
        }

        if (null != tbScanImpor.getCellEditor()) {
            tbScanImpor.getCellEditor().stopCellEditing();
        }

        refreshMappingShift();

        boolean sukses = true;
        String gagalSimpan = "";
        List<String> jadwalPerluKoreksi = new ArrayList<>();
        Map<ImportShift, Pegawai> simpan = new LinkedHashMap<>();
        Map<ImportShift, Pegawai> koreksiJadwal = new LinkedHashMap<>();
        Set<ImportShift> sebelumPeriode = new HashSet<>();

        for (Pegawai pegawai : listImport) {
            pegawai.jadwalDihapus.forEach(shift -> koreksiJadwal.put(shift, pegawai));

            for (ImportShift shift : pegawai.jadwal) {
                if (lengkapiSebelumPeriode(shift)) {
                    simpan.put(shift, pegawai);
                    sebelumPeriode.add(shift);

                    continue;
                }

                if (shift.tanggal.isBefore(importAwal) || shift.tanggal.isAfter(importAkhir)) {
                    continue;
                }

                if (!shift.kodeShift.equals(shift.kodeAsal)) {
                    koreksiJadwal.put(shift, pegawai);
                }

                if (shiftOranye(pegawai, shift)) {
                    jadwalPerluKoreksi.add(pegawai.nik + " " + pegawai.nama + ", " + shift.tanggal.format(FORMAT_TANGGAL) + " [" + shift.kodeShift + "]: " + alasanKoreksi(pegawai, shift));
                } else if (!shift.kosong()) {
                    simpan.put(shift, pegawai);
                }
            }
        }

        jadwalPerluKoreksi.forEach(item -> System.out.println("Scanlog perlu dikoreksi : " + item));

        if (simpan.isEmpty() && koreksiJadwal.isEmpty()) {
            JOptionPane.showMessageDialog(WindowImportScanlogFingerspot, jadwalPerluKoreksi.isEmpty() ? "Tidak ada presensi yang bisa disimpan..!!"
                : "Tidak ada presensi yang bisa disimpan, seluruh jadwal yang tersisa masih perlu dikoreksi..!!", "Peringatan", JOptionPane.WARNING_MESSAGE);
            return;
        }

        Set<ImportShift> sudahTersimpan = new HashSet<>();

        if (!simpan.isEmpty()) {
            Map<String, List<PresensiTersimpan>> tersimpan;

            try {
                tersimpan = loadPresensi(importAwal.minusDays(1), importAkhir.plusDays(1));
            } catch (Exception e) {
                System.out.println("Notif : " + e);
                JOptionPane.showMessageDialog(WindowImportScanlogFingerspot, "Terjadi kesalahan pada saat memeriksa presensi yang sudah tersimpan..!!", "Peringatan", JOptionPane.WARNING_MESSAGE);
                return;
            }

            for (Map.Entry<ImportShift, Pegawai> data : simpan.entrySet()) {
                ImportShift shift = data.getKey();
                LocalDateTime awal = awalWindowPresensi(shift), akhir = akhirWindowPresensi(shift);

                if (!sebelumPeriode.contains(shift) && tersimpan.getOrDefault(data.getValue().id, List.of()).stream().anyMatch(item -> !item.datang.isBefore(awal) && !item.datang.isAfter(akhir))) {
                    sudahTersimpan.add(shift);
                }
            }
        }

        long jumlahTidakLengkap = simpan.keySet().stream().filter(this::tidakLengkap).count();
        widget.CekBox gantiPresensi = new widget.CekBox();
        gantiPresensi.setText("Update kehadiran yang sudah tersimpan");

        List<Object> konfirmasi = new ArrayList<>();

        if (!jadwalPerluKoreksi.isEmpty()) {
            konfirmasi.add("Masih ada jadwal yang perlu dikoreksi (oranye), jadwal tersebut tidak disimpan dan tetap berada di draft,");
        }

        if (0 < jumlahTidakLengkap) {
            konfirmasi.add("Masih ada kehadiran dengan scan tidak lengkap pada awal/akhir periode import,");
        }

        if (!sudahTersimpan.isEmpty()) {
            konfirmasi.add("Terdapat kehadiran yang sudah tersimpan sebelumnya pada tanggal shift yang sama,");
        }

        if (!konfirmasi.isEmpty()) {
            konfirmasi.add("\ntetap lanjut?");

            if (!sudahTersimpan.isEmpty()) {
                konfirmasi.add(gantiPresensi);
            }

            if (JOptionPane.YES_OPTION != JOptionPane.showConfirmDialog(WindowImportScanlogFingerspot, konfirmasi.toArray(), "Konfirmasi", JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE)) {
                return;
            }
        }

        int jumlahDilewati = 0;

        if (!gantiPresensi.isSelected()) {
            jumlahDilewati = sudahTersimpan.size();
            simpan.keySet().removeAll(sudahTersimpan);
        }

        if (!simpan.isEmpty() || !koreksiJadwal.isEmpty()) {
            WindowImportScanlogFingerspot.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));
            try {
                Sequel.AutoComitFalse();
                for (Map.Entry<ImportShift, Pegawai> data : koreksiJadwal.entrySet()) {
                    if (!sukses) {
                        break;
                    }

                    ImportShift shift = data.getKey();
                    Pegawai pegawai = data.getValue();
                    String tanggal = shift.tanggal.toString();
                    String shiftLegacy = null == shift.shift ? SHIFT_LEGACY_DEFAULT : shift.shift;

                    if (pegawai.jadwalDihapus.contains(shift)) {
                        sukses = Sequel.menghapustfSmc(shift.table, "id = ? and tanggal = ?", pegawai.id, tanggal) && simpanJadwalLegacy(pegawai.id, shift, "");
                    } else if (null == shift.kodeAsal) {
                        sukses = Sequel.menyimpantfSmc(shift.table, "id, tanggal, kode_shift", pegawai.id, tanggal, shift.kodeShift) && simpanJadwalLegacy(pegawai.id, shift, shiftLegacy);
                    } else {
                        sukses = Sequel.mengupdatetfSmc(shift.table, "kode_shift = ?", "id = ? and tanggal = ?", shift.kodeShift, pegawai.id, tanggal) && simpanJadwalLegacy(pegawai.id, shift, shiftLegacy);
                    }

                    if (!sukses) {
                        gagalSimpan = "koreksi jadwal " + pegawai.nik + " " + pegawai.nama + ", " + shift.tanggal.format(FORMAT_TANGGAL);
                    }
                }

                for (Map.Entry<ImportShift, Pegawai> data : simpan.entrySet()) {
                    hapusPresensiShift(data.getValue(), data.getKey());
                }

                for (Map.Entry<ImportShift, Pegawai> data : simpan.entrySet()) {
                    if (!sukses) {
                        break;
                    }

                    sukses = simpanPresensiShift(data.getValue(), data.getKey(), SUMBER_IMPORT);

                    if (!sukses) {
                        gagalSimpan = "presensi " + data.getValue().nik + " " + data.getValue().nama + ", " + data.getKey().tanggal.format(FORMAT_TANGGAL);
                    }
                }

                if (sukses) {
                    Sequel.Commit();
                } else {
                    Sequel.RollBack();
                }
            } catch (Exception e) {
                System.out.println("Notif : " + e);
                sukses = false;
                gagalSimpan = "";
                Sequel.RollBack();
            } finally {
                Sequel.AutoComitTrue();
            }
            WindowImportScanlogFingerspot.setCursor(Cursor.getDefaultCursor());
        }

        if (!sukses) {
            JOptionPane.showMessageDialog(WindowImportScanlogFingerspot, (gagalSimpan.isEmpty() ? "Terjadi kesalahan pada saat menyimpan hasil import scanlog" : "Gagal menyimpan " + gagalSimpan) + "..!!", "Peringatan", JOptionPane.WARNING_MESSAGE);
            return;
        }

        Set<ImportShift> selesai = new HashSet<>(simpan.keySet());
        selesai.addAll(sudahTersimpan);
        selesaikanImport(selesai, koreksiJadwal.keySet());

        String pesan = (simpan.isEmpty() ? "Tidak ada presensi baru yang disimpan" : "Kehadiran berhasil disimpan") + "..!!" +
            (0 == jumlahDilewati ? "" : "\n" + jumlahDilewati + " presensi tidak disimpan karena sudah tersimpan sebelumnya.") +
            (listImport.isEmpty() ? "" : "\nJadwal yang masih perlu dikoreksi tetap berada di draft import scanlog.");

        JOptionPane.showMessageDialog(WindowImportScanlogFingerspot, pesan);

        if (listImport.isEmpty()) {
            hapusDraft();
            prepareImport();
            WindowImportScanlogFingerspot.dispose();
        } else {
            simpanDraft();
            tampilImpor();
        }

        tampil();
    }//GEN-LAST:event_BtnSimpanImporActionPerformed

    private void BtnKeluarImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnKeluarImporActionPerformed
        WindowImportScanlogFingerspot.dispose();
    }//GEN-LAST:event_BtnKeluarImporActionPerformed

    private void tbRekapFingerMouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tbRekapFingerMouseClicked
        if (2 == evt.getClickCount()) {
            tampilDetail();
        }
    }//GEN-LAST:event_tbRekapFingerMouseClicked

    private void tbRekapFingerKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_tbRekapFingerKeyPressed
        if (evt.getKeyCode() == KeyEvent.VK_SPACE) {
            tampilDetail();
        }
    }//GEN-LAST:event_tbRekapFingerKeyPressed

    private void BtnTerapkanActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnTerapkanActionPerformed
        terapkanKoreksi();
    }//GEN-LAST:event_BtnTerapkanActionPerformed

    private void CekDatangDetailActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_CekDatangDetailActionPerformed
        aktifkanWaktuDetail();
        terapkanKoreksi();
    }//GEN-LAST:event_CekDatangDetailActionPerformed

    private void CekPulangDetailActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_CekPulangDetailActionPerformed
        aktifkanWaktuDetail();
        terapkanKoreksi();
    }//GEN-LAST:event_CekPulangDetailActionPerformed

    private void BtnKeluarDetailActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnKeluarDetailActionPerformed
        if (null != tbScanLog.getCellEditor()) {
            tbScanLog.getCellEditor().stopCellEditing();
        }

        if (detailTersimpan && detailDiubah && JOptionPane.YES_OPTION != JOptionPane.showConfirmDialog(WindowDetailLogPresensi,
            "Perubahan presensi belum disimpan, keluar tanpa menyimpan?", "Konfirmasi", JOptionPane.YES_NO_OPTION)) {
            return;
        }

        WindowDetailLogPresensi.dispose();
    }//GEN-LAST:event_BtnKeluarDetailActionPerformed

    private void JenisDetailItemStateChanged(java.awt.event.ItemEvent evt) {//GEN-FIRST:event_JenisDetailItemStateChanged
        if (!isLoading && ItemEvent.SELECTED == evt.getStateChange()) {
            tampilShiftDetail();
        }
    }//GEN-LAST:event_JenisDetailItemStateChanged

    private void BtnHapusShiftActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnHapusShiftActionPerformed
        hapusShiftDetail();
    }//GEN-LAST:event_BtnHapusShiftActionPerformed

    private void BtnShiftDetailActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnShiftDetailActionPerformed
        DlgJamMasukSMC jammasuk = new DlgJamMasukSMC(null, true);

        jammasuk.getTable().addKeyListener(new KeyAdapter() {
            @Override
            public void keyPressed(KeyEvent e) {
                if (KeyEvent.VK_SPACE == e.getKeyCode()) {
                    e.consume();
                    jammasuk.dispose();
                }
            }
        });

        jammasuk.isCek();
        jammasuk.setSize(WindowImportScanlogFingerspot.getWidth() - 20, WindowImportScanlogFingerspot.getHeight() - 20);
        jammasuk.setLocationRelativeTo(WindowImportScanlogFingerspot);
        jammasuk.setVisible(true);

        int terpilih = jammasuk.getTable().getSelectedRow();
        if (-1 != terpilih) {
            MasterShift pilihan = cariMasterShift(jammasuk.getTable().getValueAt(terpilih, 1).toString());

            if (null != pilihan) {
                ImportShift shift = pegawaiDetail.jadwalPada(tanggalDetail, detailTable());

                if (null == shift) {
                    pegawaiDetail.tambahJadwal(tanggalDetail, detailTable(), pilihan);
                } else {
                    shift.pakai(pilihan);
                }

                refreshMappingShift();
                perbaruiJadwalDetail();
            }
        }
    }//GEN-LAST:event_BtnShiftDetailActionPerformed

    private void TabKehadiranStateChanged(javax.swing.event.ChangeEvent evt) {//GEN-FIRST:event_TabKehadiranStateChanged
        if (isVisible()) {
            BtnPrint.setEnabled(0 == TabKehadiran.getSelectedIndex());
            tampil();
        }
    }//GEN-LAST:event_TabKehadiranStateChanged

    private void BtnHapusScanActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnHapusScanActionPerformed
        hapusScan();
    }//GEN-LAST:event_BtnHapusScanActionPerformed

    private void BtnTambahScanActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnTambahScanActionPerformed
        tambahScan();
    }//GEN-LAST:event_BtnTambahScanActionPerformed

    private void ppKoreksiScanActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppKoreksiScanActionPerformed
        tampilDetail();
    }//GEN-LAST:event_ppKoreksiScanActionPerformed

    private void ppPengajuanCutiActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppPengajuanCutiActionPerformed
        bukaPengajuan(true);
    }//GEN-LAST:event_ppPengajuanCutiActionPerformed

    private void ppPengajuanIzinActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppPengajuanIzinActionPerformed
        bukaPengajuan(false);
    }//GEN-LAST:event_ppPengajuanIzinActionPerformed

    private void tbRekapFingerMousePressed(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tbRekapFingerMousePressed
        tampilPopupRekap(evt);
    }//GEN-LAST:event_tbRekapFingerMousePressed

    private void tbRekapFingerMouseReleased(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tbRekapFingerMouseReleased
        tampilPopupRekap(evt);
    }//GEN-LAST:event_tbRekapFingerMouseReleased

    private void ppPindahHariBerikutnyaActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppPindahHariBerikutnyaActionPerformed
        pindahScan(false);
    }//GEN-LAST:event_ppPindahHariBerikutnyaActionPerformed

    private void ppPindahHariSebelumnyaActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppPindahHariSebelumnyaActionPerformed
        pindahScan(true);
    }//GEN-LAST:event_ppPindahHariSebelumnyaActionPerformed

    private void BtnSimpanDetailActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnSimpanDetailActionPerformed
        simpanDetailTersimpan();
    }//GEN-LAST:event_BtnSimpanDetailActionPerformed

    private void tbKehadiranKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_tbKehadiranKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            tampilDetailTersimpan();
        }
    }//GEN-LAST:event_tbKehadiranKeyPressed

    private void tbKehadiranMouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tbKehadiranMouseClicked
        if (2 == evt.getClickCount()) {
            tampilDetailTersimpan();
        }
    }//GEN-LAST:event_tbKehadiranMouseClicked

    private void BtnResetDetailActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnResetDetailActionPerformed
        resetDetail();
    }//GEN-LAST:event_BtnResetDetailActionPerformed

    private void BtnCariImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariImporActionPerformed
        cariImpor();
    }//GEN-LAST:event_BtnCariImporActionPerformed

    private void TCariImporKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_TCariImporKeyPressed
        if (KeyEvent.VK_ENTER == evt.getKeyCode()) {
            cariImpor();
        }
    }//GEN-LAST:event_TCariImporKeyPressed

    private void TabImporStateChanged(javax.swing.event.ChangeEvent evt) {//GEN-FIRST:event_TabImporStateChanged
        if (WindowImportScanlogFingerspot.isVisible()) {
            cariImpor();
        }
    }//GEN-LAST:event_TabImporStateChanged

    private void ppHapusScanImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppHapusScanImporActionPerformed
        ubahScanImpor(item -> hapusScan(item.scan, WindowImportScanlogFingerspot));
    }//GEN-LAST:event_ppHapusScanImporActionPerformed

    private void ppKoreksiScanImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppKoreksiScanImporActionPerformed
        koreksiScanImpor();
    }//GEN-LAST:event_ppKoreksiScanImporActionPerformed

    private void ppPengajuanCutiImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppPengajuanCutiImporActionPerformed
        pengajuanScanImpor(true);
    }//GEN-LAST:event_ppPengajuanCutiImporActionPerformed

    private void ppPengajuanIzinImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppPengajuanIzinImporActionPerformed
        pengajuanScanImpor(false);
    }//GEN-LAST:event_ppPengajuanIzinImporActionPerformed

    private void ppPindahHariBerikutnyaImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppPindahHariBerikutnyaImporActionPerformed
        ubahScanImpor(item -> pindahScan(item.scan, false, WindowImportScanlogFingerspot));
    }//GEN-LAST:event_ppPindahHariBerikutnyaImporActionPerformed

    private void ppPindahHariSebelumnyaImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppPindahHariSebelumnyaImporActionPerformed
        ubahScanImpor(item -> pindahScan(item.scan, true, WindowImportScanlogFingerspot));
    }//GEN-LAST:event_ppPindahHariSebelumnyaImporActionPerformed

    private void tbScanImporKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_tbScanImporKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            koreksiScanImpor();
        }
    }//GEN-LAST:event_tbScanImporKeyPressed

    private void tbScanImporMouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tbScanImporMouseClicked
        if (2 == evt.getClickCount()) {
            koreksiScanImpor();
        }
    }//GEN-LAST:event_tbScanImporMouseClicked

    private void CekSemuaImporActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_CekSemuaImporActionPerformed
        tampilHasilImport();
    }//GEN-LAST:event_CekSemuaImporActionPerformed

    /**
     * @param args the command line arguments
     */
    public static void main(String args[]) {
        java.awt.EventQueue.invokeLater(() -> {
            DlgKehadiranSMC dialog = new DlgKehadiranSMC(new javax.swing.JFrame(), true);
            dialog.addWindowListener(new java.awt.event.WindowAdapter() {
                @Override
                public void windowClosing(java.awt.event.WindowEvent e) {
                    System.exit(0);
                }
            });
            dialog.setVisible(true);
        });
    }

    // Variables declaration - do not modify//GEN-BEGIN:variables
    private widget.ComboBox BlnCari;
    private widget.Button BtnAll;
    private widget.Button BtnCari;
    private widget.Button BtnCariImpor;
    private widget.Button BtnHapusScan;
    private widget.Button BtnHapusShift;
    private widget.Button BtnImport;
    private widget.Button BtnImportScanlog;
    private widget.Button BtnKeluar;
    private widget.Button BtnKeluarDetail;
    private widget.Button BtnKeluarImpor;
    private widget.Button BtnPrint;
    private widget.Button BtnResetDetail;
    private widget.Button BtnShiftDetail;
    private widget.Button BtnSimpanDetail;
    private widget.Button BtnSimpanImpor;
    private widget.Button BtnTambahScan;
    private widget.Button BtnTerapkan;
    private widget.CekBox CekDatangDetail;
    private widget.CekBox CekPulangDetail;
    private widget.CekBox CekSemuaImpor;
    private smc.ui.swing.ComboBoxSMC Departemen;
    private widget.TextBox JamShiftDetail;
    private widget.ComboBox JenisDetail;
    private widget.TextBox KdShiftDetail;
    private widget.Label LBerkas;
    private widget.Label LCount;
    private widget.Label LCountImpor;
    private widget.Label LPegawaiDetail;
    private widget.Label LPeriode;
    private widget.Label LPeriodeImpor;
    private widget.Label LStatusDetail;
    private widget.TextBox NmShiftDetail;
    private widget.PopupMenu PopupRekapFinger;
    private widget.PopupMenu PopupScanImpor;
    private widget.PopupMenu PopupScanLog;
    private widget.ScrollPane Scroll;
    private widget.ScrollPane Scroll1;
    private widget.ScrollPane Scroll2;
    private widget.ScrollPane Scroll3;
    private widget.ScrollPane ScrollLog;
    private smc.ui.swing.ComboBoxSMC StatusKerja;
    private widget.TextBox TCari;
    private widget.TextBox TCariImpor;
    private widget.TabPane TabImpor;
    private widget.TabPane TabKehadiran;
    private widget.Tanggal TglDatangDetail;
    private widget.Tanggal TglPulangDetail;
    private widget.Tanggal TglScanDetail;
    private widget.ComboBox ThnCari;
    private javax.swing.JDialog WindowDetailLogPresensi;
    private javax.swing.JDialog WindowImportScanlogFingerspot;
    private widget.ComboBox cmbJamDatang;
    private widget.ComboBox cmbJamPulang;
    private widget.ComboBox cmbJamScan;
    private widget.ComboBox cmbMenitDatang;
    private widget.ComboBox cmbMenitPulang;
    private widget.ComboBox cmbMenitScan;
    private widget.ComboBox cmbModeScan;
    private widget.InternalFrame internalFrame1;
    private widget.InternalFrame internalFrame2;
    private widget.InternalFrame internalFrame3;
    private widget.Label jLabel6;
    private widget.Label jLabel7;
    private javax.swing.JPanel jPanel1;
    private widget.Label label11;
    private widget.Label label12;
    private widget.Label label13;
    private widget.Label label14;
    private widget.Label label15;
    private widget.Label label16;
    private widget.Label label17;
    private widget.Label label18;
    private widget.Label label19;
    private widget.Label label20;
    private widget.Label label21;
    private widget.Label label22;
    private widget.Label label23;
    private widget.panelisi panelGlass5;
    private widget.panelisi panelGlass7;
    private widget.PanelBiasa panelatas1;
    private widget.PanelBiasa panelatas2;
    private widget.panelisi panelbawah1;
    private widget.panelisi panelbawah2;
    private widget.MenuItem ppHapusScanImpor;
    private widget.MenuItem ppKoreksiScan;
    private widget.MenuItem ppKoreksiScanImpor;
    private widget.MenuItem ppPengajuanCuti;
    private widget.MenuItem ppPengajuanCutiImpor;
    private widget.MenuItem ppPengajuanIzin;
    private widget.MenuItem ppPengajuanIzinImpor;
    private widget.MenuItem ppPindahHariBerikutnya;
    private widget.MenuItem ppPindahHariBerikutnyaImpor;
    private widget.MenuItem ppPindahHariSebelumnya;
    private widget.MenuItem ppPindahHariSebelumnyaImpor;
    private widget.Table tbKehadiran;
    private widget.Table tbLogPresensi;
    private widget.Table tbRekapFinger;
    private widget.Table tbScanImpor;
    private widget.Table tbScanLog;
    // End of variables declaration//GEN-END:variables

    public void isCek() {
        BtnImport.setEnabled(akses.getrekap_kehadiran_smc());
    }

    private void tampil() {
        if (1 == TabKehadiran.getSelectedIndex()) {
            tampilLogPresensi();

            return;
        }

        if (!ceksukses) {
            ceksukses = true;
            this.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));
            loadCutoff();
            tampilPeriode();
            prepareKehadiran();

            new SwingWorker<Void, Object[]>() {
                final LocalDate awal = periodeAwal;
                final LocalDate akhir = periodeAkhir;
                final String cari = TCari.getText().trim();
                final String departemen = null == Departemen.getSelectedKey() || "semua".equals(Departemen.getSelectedKey()) ? "" : Departemen.getSelectedKey().toString();
                final String statuskerja = null == StatusKerja.getSelectedKey() || "semua".equals(StatusKerja.getSelectedKey()) ? "" : StatusKerja.getSelectedKey().toString();

                @Override
                protected Void doInBackground() throws Exception {
                    final int jumlahHari = (int) ChronoUnit.DAYS.between(awal, akhir) + 1;
                    final int liburNasional = Sequel.cariIntegerSmc("select count(*) from set_hari_libur where set_hari_libur.tanggal between ? and ?", awal.toString(), akhir.toString());
                    int hariMinggu = 0;

                    for (LocalDate tgl = awal; !tgl.isAfter(akhir); tgl = tgl.plusDays(1)) {
                        if (DayOfWeek.SUNDAY == tgl.getDayOfWeek()) {
                            hariMinggu++;
                        }
                    }

                    List<String> paramJadwal = new ArrayList<>();
                    StringBuilder slotJadwal = new StringBuilder();

                    for (YearMonth bulan = YearMonth.from(awal); !bulan.isAfter(YearMonth.from(akhir)); bulan = bulan.plusMonths(1)) {
                        int hariAwal = bulan.equals(YearMonth.from(awal)) ? awal.getDayOfMonth() : 1;
                        int hariAkhir = bulan.equals(YearMonth.from(akhir)) ? akhir.getDayOfMonth() : bulan.lengthOfMonth();

                        slotJadwal.append("when jadwal_pegawai.tahun = ? and jadwal_pegawai.bulan = ? then ");
                        for (int h = hariAwal; h <= hariAkhir; h++) {
                            slotJadwal.append(h == hariAwal ? "" : " + ").append("if(jadwal_pegawai.h").append(h).append(" = '', 0, 1)");
                        }

                        slotJadwal.append(" ");
                        paramJadwal.add(String.valueOf(bulan.getYear()));
                        paramJadwal.add(String.format("%02d", bulan.getMonthValue()));
                    }

                    final String sqlJadwal = "select ifnull(sum(case " + slotJadwal + "else 0 end), 0) from jadwal_pegawai where jadwal_pegawai.id = ?";

                    final Map<String, List<ImportShift>> jadwalPerID = new HashMap<>();
                    loadJadwal(awal, akhir, id -> jadwalPerID.computeIfAbsent(id, k -> new ArrayList<>()));
                    jadwalPerID.values().forEach(jadwal -> jadwal.sort(Comparator.comparing(shift -> shift.jadwalMasuk)));
                    final Map<String, List<PresensiTersimpan>> presensiPerID = loadPresensi(awal, akhir);
                    final Map<String, Map<LocalDate, String>> keterangan = new HashMap<>();

                    loadIzinCuti(awal, akhir, nik -> keterangan.computeIfAbsent(nik, k -> new HashMap<>()));

                    try (PreparedStatement ps = koneksi.prepareStatement(
                        "select pegawai.nik, pegawai.nama, departemen.nama, pegawai.id, pegawai.wajibmasuk, count(rekap_presensi.id) as hadir, count(if(rekap_presensi.status like '%Terlambat I%', 1, null)) as terlambat " +
                        "from pegawai inner join departemen on pegawai.departemen = departemen.dep_id inner join stts_kerja on stts_kerja.stts = pegawai.stts_kerja left join rekap_presensi on rekap_presensi.id = pegawai.id and rekap_presensi.jam_datang between ? and ? where pegawai.stts_aktif != 'KELUAR' " + (departemen.isBlank() ? ""
                        : "and pegawai.departemen = ? ") + (statuskerja.isBlank() ? "" : "and pegawai.stts_kerja = ? ") + (cari.isBlank() ? "" : "and (pegawai.nik like ? or pegawai.nama like ?) ") +
                        "group by pegawai.id, pegawai.nik, pegawai.nama, departemen.nama, pegawai.wajibmasuk order by pegawai.nik"
                    )) {
                        int p = 0;
                        ps.setString(++p, awal + " 00:00:00");
                        ps.setString(++p, akhir + " 23:59:59");

                        if (!departemen.isBlank()) {
                            ps.setString(++p, departemen);
                        }

                        if (!statuskerja.isBlank()) {
                            ps.setString(++p, statuskerja);
                        }

                        if (!cari.isBlank()) {
                            ps.setString(++p, "%" + cari + "%");
                            ps.setString(++p, "%" + cari + "%");
                        }

                        try (ResultSet rs = ps.executeQuery()) {
                            while (rs.next()) {
                                int wajibmasuk;

                                switch (rs.getInt("wajibmasuk")) {
                                    case -1:
                                        wajibmasuk = 0;
                                        break;
                                    case -2:
                                        wajibmasuk = jumlahHari - 4;
                                        break;
                                    case -3:
                                        wajibmasuk = jumlahHari - 2 - liburNasional;
                                        break;
                                    case -4:
                                        wajibmasuk = jumlahHari - hariMinggu;
                                        break;
                                    case -5:
                                        List<String> param = new ArrayList<>(paramJadwal);
                                        param.add(rs.getString("id"));
                                        wajibmasuk = Sequel.cariIntegerSmc(sqlJadwal, param.toArray(String[]::new));
                                        break;
                                    case 0:
                                        wajibmasuk = jumlahHari - hariMinggu - liburNasional;
                                        break;
                                    default:
                                        wajibmasuk = rs.getInt("wajibmasuk");
                                        break;
                                }

                                List<ImportShift> jadwal = jadwalPerID.getOrDefault(rs.getString("id"), List.of());
                                List<PresensiTersimpan> presensi = presensiPerID.getOrDefault(rs.getString("id"), List.of());
                                Map<LocalDate, String> izinCuti = keterangan.getOrDefault(rs.getString(1), Map.of());

                                int cuti = (int) izinCuti.values().stream().filter("C"::equals).count();
                                int izin = izinCuti.size() - cuti;

                                List<Object> baris = new ArrayList<>(List.of(rs.getString(1), rs.getString(2), rs.getString(3)));
                                int absenJadwal = 0;

                                for (LocalDate tgl = awal; !tgl.isAfter(akhir); tgl = tgl.plusDays(1)) {
                                    String teks = teksKehadiran(jadwal, presensi, izinCuti.get(tgl), tgl);
                                    absenJadwal += teks.split(TANDA_ABSEN, -1).length - 1;
                                    baris.add(teks);
                                }

                                int absen = 0 < rs.getInt("wajibmasuk") ? absenJadwal : Math.max(0, wajibmasuk - rs.getInt("hadir") - cuti - izin);

                                baris.addAll(List.of(wajibmasuk, cuti, izin, absen, Math.max(0, wajibmasuk - (cuti + izin + absen)), rs.getInt("terlambat")));

                                publish(baris.toArray());
                            }
                        }
                    }

                    return null;
                }

                @Override
                protected void process(List<Object[]> chunks) {
                    chunks.forEach(tabMode::addRow);
                }

                @Override
                protected void done() {
                    try {
                        get();
                    } catch (Exception e) {
                        System.out.println("Notif : " + e);
                    }
                    tabMode.fireTableDataChanged();
                    LCount.setText(tabMode.getRowCount() + "");
                    DlgKehadiranSMC.this.setCursor(Cursor.getDefaultCursor());
                    ceksukses = false;
                }
            }.execute();
        }
    }

    private void tampilLogPresensi() {
        if (ceksukses) {
            return;
        }

        ceksukses = true;
        this.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));
        loadCutoff();
        tampilPeriode();

        final List<? extends RowSorter.SortKey> urutan = tbLogPresensi.getRowSorter().getSortKeys();
        tbLogPresensi.getRowSorter().setSortKeys(null);
        tabModeLog.setRowCount(0);

        new SwingWorker<Void, Object[]>() {
            final LocalDate awal = periodeAwal;
            final LocalDate akhir = periodeAkhir;
            final String cari = TCari.getText().trim();
            final String departemen = null == Departemen.getSelectedKey() || "semua".equals(Departemen.getSelectedKey()) ? "" : Departemen.getSelectedKey().toString();
            final String statuskerja = null == StatusKerja.getSelectedKey() || "semua".equals(StatusKerja.getSelectedKey()) ? "" : StatusKerja.getSelectedKey().toString();

            @Override
            protected Void doInBackground() throws Exception {
                try (PreparedStatement ps = koneksi.prepareStatement(
                    "select pegawai.nik, pegawai.nama, set_kode_shift_smc.kode_shift, ifnull(jam_masuk_smc.nama_shift, rekap_presensi.shift) as nama_shift, " +
                    "concat(time_format(jam_masuk_smc.jam_masuk, '%H:%i'), ' - ', time_format(jam_masuk_smc.jam_pulang, '%H:%i')) as jadwal_shift, date_format(rekap_presensi.jam_datang, '%d-%m-%Y') as tgl_datang, " +
                    "if(rekap_presensi.keterangan like '%" + KETERANGAN_TANPA_MASUK + "%', '" + JAM_KOSONG + "', date_format(rekap_presensi.jam_datang, '%H:%i')) as jam_datang, " +
                    "date_format(ifnull(rekap_presensi.jam_pulang, rekap_presensi.jam_datang), '%d-%m-%Y') as tgl_pulang, " +
                    "ifnull(date_format(rekap_presensi.jam_pulang, '%H:%i'), '" + JAM_KOSONG + "') as jam_pulang from rekap_presensi inner join pegawai on pegawai.id = rekap_presensi.id left join set_kode_shift_smc on set_kode_shift_smc.shift = rekap_presensi.shift " +
                    "left join jam_masuk_smc on jam_masuk_smc.kode_shift = set_kode_shift_smc.kode_shift where rekap_presensi.jam_datang between ? and ? and pegawai.stts_aktif != 'KELUAR' " + (departemen.isBlank() ? "" : "and pegawai.departemen = ? ") +
                    (statuskerja.isBlank() ? "" : "and pegawai.stts_kerja = ? ") + (cari.isBlank() ? "" : "and (pegawai.nik like ? or pegawai.nama like ? or date_format(rekap_presensi.jam_datang, '%d-%m-%Y') like ?) ") +
                    "order by pegawai.nik, rekap_presensi.jam_datang"
                )) {
                    int p = 0;
                    ps.setString(++p, awal + " 00:00:00");
                    ps.setString(++p, akhir + " 23:59:59");

                    if (!departemen.isBlank()) {
                        ps.setString(++p, departemen);
                    }

                    if (!statuskerja.isBlank()) {
                        ps.setString(++p, statuskerja);
                    }

                    if (!cari.isBlank()) {
                        ps.setString(++p, "%" + cari + "%");
                        ps.setString(++p, "%" + cari + "%");
                        ps.setString(++p, "%" + cari + "%");
                    }

                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            publish(new Object[] {rs.getString("nik"), rs.getString("nama"), rs.getString("tgl_datang"), rs.getString("jam_datang"), "Masuk", rs.getString("kode_shift"), rs.getString("nama_shift"), rs.getString("jadwal_shift")});
                            publish(new Object[] {rs.getString("nik"), rs.getString("nama"), rs.getString("tgl_pulang"), rs.getString("jam_pulang"), "Pulang", rs.getString("kode_shift"), rs.getString("nama_shift"), rs.getString("jadwal_shift")});
                        }
                    }
                }

                return null;
            }

            @Override
            protected void process(List<Object[]> chunks) {
                chunks.forEach(tabModeLog::addRow);
            }

            @Override
            protected void done() {
                try {
                    get();
                } catch (Exception e) {
                    System.out.println("Notif : " + e);
                }

                tbLogPresensi.getRowSorter().setSortKeys(urutan);
                LCount.setText(tabModeLog.getRowCount() + "");
                DlgKehadiranSMC.this.setCursor(Cursor.getDefaultCursor());
                ceksukses = false;
            }
        }.execute();
    }

    private void loadCombo() {
        Departemen.removeAllItems();
        StatusKerja.removeAllItems();

        try (ResultSet rs = koneksi.createStatement().executeQuery("select departemen.dep_id, departemen.nama from departemen order by departemen.nama")) {
            Departemen.addItem("semua", "Semua");
            while (rs.next()) {
                Departemen.addItem(rs.getString(1), rs.getString(2));
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }

        try (ResultSet rs = koneksi.createStatement().executeQuery("select stts_kerja.stts, stts_kerja.ktg from stts_kerja order by stts_kerja.ktg")) {
            StatusKerja.addItem("semua", "Semua");
            while (rs.next()) {
                StatusKerja.addItem(rs.getString(1), rs.getString(2));
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
    }

    private void loadCutoff() {
        tglCutoff = Sequel.cariIntegerSmc("select ifnull(setting.tgl_cutoff_gaji, 0) from setting");
    }

    private void tampilPeriode() {
        YearMonth bulan = YearMonth.of(Integer.parseInt(ThnCari.getSelectedItem().toString()), Integer.parseInt(BlnCari.getSelectedItem().toString()));
        periodeAwal = akhirPeriode(bulan.minusMonths(1)).plusDays(1);
        periodeAkhir = akhirPeriode(bulan);
        LPeriode.setText("Periode : " + periodeAwal.format(FORMAT_TANGGAL) + " s.d. " + periodeAkhir.format(FORMAT_TANGGAL));
    }

    private LocalDate akhirPeriode(YearMonth bulan) {
        return 0 < tglCutoff && tglCutoff < bulan.lengthOfMonth() ? bulan.atDay(tglCutoff) : bulan.atEndOfMonth();
    }

    private void prepareKehadiran() {
        List<Object> kolom = new ArrayList<>(List.of("NIP", "Nama", "Departemen"));
        kolomMinggu.clear();
        kehadiranAwal = periodeAwal;

        for (LocalDate tgl = periodeAwal; !tgl.isAfter(periodeAkhir); tgl = tgl.plusDays(1)) {
            if (DayOfWeek.SUNDAY == tgl.getDayOfWeek()) {
                kolomMinggu.add(kolom.size());
            }

            kolom.add(tgl.format(FORMAT_KOLOM));
        }

        kolom.addAll(List.of(KOLOM_REKAP));

        tabMode.setDataVector(new Object[0][], kolom.toArray());
        tbKehadiran.getColumnModel().getColumn(0).setPreferredWidth(100);
        tbKehadiran.getColumnModel().getColumn(1).setPreferredWidth(200);
        tbKehadiran.getColumnModel().getColumn(2).setPreferredWidth(100);

        int kolomRekap = tabMode.getColumnCount() - KOLOM_REKAP.length;
        for (int i = KOLOM_TANGGAL_AWAL; i < kolomRekap; i++) {
            tbKehadiran.getColumnModel().getColumn(i).setPreferredWidth(45);
        }

        for (int i = 0; i < KOLOM_REKAP.length; i++) {
            tbKehadiran.getColumnModel().getColumn(kolomRekap + i).setPreferredWidth(LEBAR_KOLOM_REKAP[i]);
        }
    }

    private Map<String, List<PresensiTersimpan>> loadPresensi(LocalDate awal, LocalDate akhir) throws Exception {
        Map<String, List<PresensiTersimpan>> presensi = new HashMap<>();
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select rekap_presensi.id, rekap_presensi.jam_datang, rekap_presensi.jam_pulang is null or rekap_presensi.keterangan like ? as tidak_lengkap from rekap_presensi " +
            "where rekap_presensi.jam_datang between ? and ? order by rekap_presensi.jam_datang"
        )) {
            ps.setString(1, "%" + KETERANGAN_TANPA_MASUK + "%");
            ps.setString(2, awal.minusDays(1) + " 00:00:00");
            ps.setString(3, akhir.plusDays(1) + " 23:59:59");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    presensi.computeIfAbsent(rs.getString("id"), k -> new ArrayList<>()).add(new PresensiTersimpan(rs.getTimestamp("jam_datang").toLocalDateTime(), rs.getBoolean("tidak_lengkap")));
                }
            }
        }
        return presensi;
    }

    private String teksKehadiran(List<ImportShift> jadwal, List<PresensiTersimpan> presensi, String keterangan, LocalDate tanggal) {
        String tanda = null == keterangan ? "" : "C".equals(keterangan) ? " /C" : " /I";

        List<ImportShift> jadwalHari = jadwal.stream()
            .filter(shift -> shift.tanggal.equals(tanggal))
            .collect(Collectors.toList());

        if (jadwalHari.isEmpty()) {
            return tanda;
        }

        return jadwalHari.stream()
            .map(shift -> {
                PresensiTersimpan tercatat = presensi.stream()
                    .filter(item -> {
                        boolean dalamWindow = !item.datang.isBefore(shift.windowSebelumMasuk()) && item.datang.isBefore(shift.jadwalPulang);
                        boolean satuJadwalSehari = (1 == jadwalHari.size()) && item.datang.toLocalDate().equals(shift.tanggal);

                        return dalamWindow || satuJadwalSehari;
                    })
                    .findFirst()
                    .orElse(null);

                return shift.kodeShift + (
                    (null != tercatat && tercatat.tidakLengkap) ? TANDA_TIDAK_LENGKAP
                    : !tanda.isEmpty() ? tanda
                    : (null == tercatat && shift.tanggal.isBefore(LocalDate.now())) ? TANDA_ABSEN
                    : ""
                );
            })
            .collect(Collectors.joining(", "));
    }

    private void prepareImport() {
        importDikoreksi = false;
        berkasSalinan.clear();
        listImport.clear();
        listRekap.clear();
        listScanImpor.clear();
        tabModeScanImpor.setRowCount(0);
        LBerkas.setText("-");
        LBerkas.setToolTipText(null);
        LPeriodeImpor.setText("-");
        List<Object> kolom = new ArrayList<>(List.of("NIP", "Nama", "Departemen"));
        for (LocalDate tgl = importAwal; null != tgl && !tgl.isAfter(importAkhir); tgl = tgl.plusDays(1)) {
            kolom.add(tgl.format(FORMAT_KOLOM));
        }

        tabModeImport.setDataVector(new Object[0][], kolom.toArray());

        tbRekapFinger.getColumnModel().getColumn(0).setPreferredWidth(90);
        tbRekapFinger.getColumnModel().getColumn(1).setPreferredWidth(180);
        tbRekapFinger.getColumnModel().getColumn(2).setPreferredWidth(110);

        for (int i = KOLOM_TANGGAL_AWAL; i < tabModeImport.getColumnCount(); i++) {
            tbRekapFinger.getColumnModel().getColumn(i).setPreferredWidth(115);
        }

        LCountImpor.setText("0");
    }

    private void tampilHasilImport() {
        String[] kata = kataCari();

        listRekap.clear();
        tabModeImport.setRowCount(0);
        for (Pegawai pegawai : listImport) {
            if (!cocok(kata, pegawai.nik, pegawai.nama) || (!CekSemuaImpor.isSelected() && !adaOranye(pegawai))) {
                continue;
            }

            listRekap.add(pegawai);

            List<Object> baris = new ArrayList<>(List.of(pegawai.nik, pegawai.nama, pegawai.departemen));

            for (LocalDate tgl = importAwal; !tgl.isAfter(importAkhir); tgl = tgl.plusDays(1)) {
                baris.add(teksSel(pegawai, tgl));
            }

            tabModeImport.addRow(baris.toArray());
        }

        hitungImpor();
    }

    private void tampilImpor() {
        tampilHasilImport();
        tampilScanImpor();
    }

    private void cariImpor() {
        if (null != tbScanImpor.getCellEditor()) {
            tbScanImpor.getCellEditor().stopCellEditing();
        }

        if (0 == TabImpor.getSelectedIndex()) {
            tampilHasilImport();
        } else {
            tampilScanImpor();
        }
    }

    private void hitungImpor() {
        LCountImpor.setText(String.valueOf(0 == TabImpor.getSelectedIndex() ? listRekap.size() : listScanImpor.size()));
    }

    private String[] kataCari() {
        String teks = TCariImpor.getText().trim().toLowerCase();

        return teks.isEmpty() ? new String[0] : teks.split("\\s+");
    }

    private static boolean cocok(String[] kata, String... isi) {
        String gabungan = String.join("\n", isi).toLowerCase();
        for (String item : kata) {
            if (!gabungan.contains(item)) {
                return false;
            }
        }

        return true;
    }

    private void tampilScanImpor() {
        ScanImpor terpilih = scanImporTerpilih();
        String[] kata = kataCari();
        List<ScanImpor> data = new ArrayList<>();

        for (Pegawai pegawai : listImport) {
            for (ScanFinger scan : pegawai.scan) {
                if (null != scan.kunciRekap) {
                    continue;
                }

                String kodeShift = pegawai.jadwalPada(scan.waktu.toLocalDate()).stream()
                    .map(shift -> shift.kodeShift)
                    .collect(Collectors.joining(", "));

                if (cocok(kata, kodeShift, pegawai.nik, pegawai.nama, scan.waktu.format(FORMAT_TANGGAL), scan.waktu.format(FORMAT_JAM), modeMesin(scan), teksMode(scan.masuk), scan.dipakai)) {
                    data.add(new ScanImpor(pegawai, scan, kodeShift));
                }
            }
        }

        data.sort(Comparator.<ScanImpor, Boolean>comparing(item -> item.kodeShift.isEmpty())
            .thenComparing(item -> item.kodeShift)
            .thenComparing(item -> item.pegawai.nik)
            .thenComparing(item -> item.scan.waktu));

        isLoading = true;

        listScanImpor.clear();
        listScanImpor.addAll(data);
        tabModeScanImpor.setRowCount(0);
        for (ScanImpor item : data) {
            tabModeScanImpor.getDataVector().add(new Vector<>(Arrays.asList(
                item.kodeShift,
                item.pegawai.nik,
                item.pegawai.nama,
                item.scan.waktu.format(FORMAT_TANGGAL),
                item.scan.waktu.format(FORMAT_JAM),
                modeMesin(item.scan),
                teksMode(item.scan.masuk),
                item.scan.dipakai
            )));
        }
        tabModeScanImpor.fireTableDataChanged();

        isLoading = false;

        int baris = null == terpilih ? -1 : listScanImpor.stream()
            .filter(item -> item.scan == terpilih.scan)
            .findFirst()
            .map(listScanImpor::indexOf)
            .orElse(-1);

        if (0 <= baris) {
            int barisTabel = tbScanImpor.convertRowIndexToView(baris);
            tbScanImpor.setRowSelectionInterval(barisTabel, barisTabel);
            tbScanImpor.scrollRectToVisible(tbScanImpor.getCellRect(barisTabel, 0, true));
        }

        hitungImpor();
    }

    private void perbaruiScanImpor(Pegawai pegawai) {
        isLoading = true;
        for (int i = 0; i < listScanImpor.size(); i++) {
            ScanImpor item = listScanImpor.get(i);
            if (item.pegawai == pegawai) {
                tabModeScanImpor.setValueAt(teksMode(item.scan.masuk), i, KOLOM_MODE_IMPOR);
                tabModeScanImpor.setValueAt(item.scan.dipakai, i, KOLOM_DIPAKAI_IMPOR);
            }
        }
        isLoading = false;
    }

    private ScanImpor scanImporTerpilih() {
        int baris = tbScanImpor.getSelectedRow();
        if (0 > baris) {
            return null;
        }

        baris = tbScanImpor.convertRowIndexToModel(baris);

        return baris < listScanImpor.size() ? listScanImpor.get(baris) : null;
    }

    private ScanImpor pilihScanImpor() {
        if (null != tbScanImpor.getCellEditor()) {
            tbScanImpor.getCellEditor().stopCellEditing();
        }

        ScanImpor item = scanImporTerpilih();
        if (null == item) {
            JOptionPane.showMessageDialog(WindowImportScanlogFingerspot, "Silahkan pilih scan terlebih dahulu..!!");
        }

        return item;
    }

    private LocalDate tanggalScanImpor(ScanImpor item) {
        ImportShift shift = item.scan.shift;

        return null != shift && !shift.tanggal.isBefore(importAwal) && !shift.tanggal.isAfter(importAkhir) ? shift.tanggal : item.scan.waktu.toLocalDate();
    }

    private void ubahModeScanImpor(int baris) {
        if (baris >= listScanImpor.size()) {
            return;
        }

        ScanImpor item = listScanImpor.get(baris);
        item.scan.masuk = modeScan(String.valueOf(tabModeScanImpor.getValueAt(baris, KOLOM_MODE_IMPOR)));

        attachScan(item.pegawai);
        updateRow(item.pegawai);
        importDikoreksi = true;
        simpanDraft();
    }

    private void koreksiScanImpor() {
        ScanImpor item = pilihScanImpor();
        if (null == item) {
            return;
        }

        refreshMappingShift();

        detailTersimpan = false;
        bukaDetail(item.pegawai, tanggalScanImpor(item), WindowImportScanlogFingerspot);

        tampilScanImpor();
    }

    private void ubahScanImpor(Consumer<ScanImpor> aksi) {
        ScanImpor item = pilihScanImpor();
        if (null == item) {
            return;
        }

        pegawaiDetail = item.pegawai;
        tanggalDetail = tanggalScanImpor(item);
        detailTersimpan = false;

        aksi.accept(item);

        tampilScanImpor();
    }

    private void pengajuanScanImpor(boolean cuti) {
        ScanImpor item = pilihScanImpor();
        if (null != item) {
            bukaPengajuan(cuti, item.pegawai, item.scan.waktu.toLocalDate());
        }
    }

    private void updateRow(Pegawai pegawai) {
        perbaruiScanImpor(pegawai);

        int baris = listRekap.indexOf(pegawai);

        if (0 > baris) {
            return;
        }

        int kolom = KOLOM_TANGGAL_AWAL;
        for (LocalDate tgl = importAwal; !tgl.isAfter(importAkhir); tgl = tgl.plusDays(1)) {
            tabModeImport.setValueAt(teksSel(pegawai, tgl), baris, kolom++);
        }
    }

    private boolean adaOranye(Pegawai pegawai) {
        for (LocalDate tgl = importAwal; !tgl.isAfter(importAkhir); tgl = tgl.plusDays(1)) {
            if (WARNA_TIDAK_LENGKAP.equals(warnaCell(pegawai, tgl))) {
                return true;
            }
        }

        return false;
    }

    private void selesaikanImport(Set<ImportShift> selesai, Set<ImportShift> jadwalDisimpan) {
        List<Pegawai> tersisa = new ArrayList<>();

        for (Pegawai pegawai : listImport) {
            pegawai.jadwalDihapus.clear();

            for (ImportShift shift : new ArrayList<>(pegawai.jadwal)) {
                if (jadwalDisimpan.contains(shift)) {
                    shift.kodeAsal = shift.kodeShift;
                }

                if (!selesai.contains(shift)) {
                    continue;
                }

                pegawai.jadwal.remove(shift);
                if (!shift.tanggal.isBefore(importAwal)) {
                    pegawai.selesai.add(shift);
                }

                pegawai.scan.removeIf(scan -> {
                    if (shift != scan.shift && shift != scan.tersimpan) {
                        return false;
                    }

                    pegawai.scanSelesai.add(scan.waktu);

                    return true;
                });
            }

            attachScan(pegawai);

            if (adaOranye(pegawai)) {
                tersisa.add(pegawai);
            }
        }

        listImport.clear();
        listImport.addAll(tersisa);
    }

    private List<File> pilihScanlog(Component parent) {
        chooser.setDialogTitle("Pilih berkas scanlog fingerspot");
        chooser.setFileFilter(new FileNameExtensionFilter("Berkas Excel (*.xlsx, *.xls)", "xlsx", "xls"));
        chooser.setMultiSelectionEnabled(true);

        return JFileChooser.APPROVE_OPTION == chooser.showOpenDialog(parent) ? List.of(chooser.getSelectedFiles()) : List.of();
    }

    private void tampilPopupRekap(MouseEvent evt) {
        if (!evt.isPopupTrigger()) {
            return;
        }

        int baris = tbRekapFinger.rowAtPoint(evt.getPoint()), kolom = tbRekapFinger.columnAtPoint(evt.getPoint());
        if (0 > baris || baris >= listRekap.size() || KOLOM_TANGGAL_AWAL > kolom) {
            return;
        }

        tbRekapFinger.changeSelection(baris, kolom, false, false);
        ppPengajuanCuti.setEnabled(akses.getpengajuan_cuti());
        ppPengajuanIzin.setEnabled(akses.getpengajuan_izin_smc());
        PopupRekapFinger.show(tbRekapFinger, evt.getX(), evt.getY());
    }

    private void bukaPengajuan(boolean cuti) {
        int baris = tbRekapFinger.getSelectedRow(), kolom = tbRekapFinger.getSelectedColumn();
        if (0 > baris || baris >= listRekap.size() || KOLOM_TANGGAL_AWAL > kolom) {
            return;
        }

        bukaPengajuan(cuti, listRekap.get(baris), importAwal.plusDays(kolom - KOLOM_TANGGAL_AWAL));
    }

    private void bukaPengajuan(boolean cuti, Pegawai pegawai, LocalDate tanggalPengajuan) {
        Date tanggal = Date.from(tanggalPengajuan.atStartOfDay(ZoneId.systemDefault()).toInstant());

        JDialog form;
        if (cuti) {
            PengajuanCutiAdmin pengajuan = new PengajuanCutiAdmin(null, true);
            pengajuan.isCek();
            pengajuan.addWindowListener(new WindowAdapter() {
                @Override
                public void windowOpened(WindowEvent e) {
                    pengajuan.setPegawaiSmc(pegawai.nik, tanggal);
                }
            });
            form = pengajuan;
        } else {
            PengajuanIzinAdminSMC pengajuan = new PengajuanIzinAdminSMC(null, true);
            pengajuan.isCek();
            pengajuan.addWindowListener(new WindowAdapter() {
                @Override
                public void windowOpened(WindowEvent e) {
                    pengajuan.setPegawai(pegawai.nik, tanggal);
                }
            });
            form = pengajuan;
        }

        form.setSize(WindowImportScanlogFingerspot.getWidth() - 20, WindowImportScanlogFingerspot.getHeight() - 20);
        form.setLocationRelativeTo(WindowImportScanlogFingerspot);
        form.setVisible(true);

        muatUlangKeterangan();
    }

    private void muatUlangKeterangan() {
        Map<String, Pegawai> pegawaiPerID = new HashMap<>();
        for (Pegawai pegawai : listImport) {
            pegawai.keterangan.clear();
            pegawaiPerID.put(pegawai.id, pegawai);
        }

        try {
            loadKeterangan(pegawaiPerID);
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }

        for (Pegawai pegawai : listImport) {
            if (pegawai.bebasScanlog) {
                attachScan(pegawai);
            }

            updateRow(pegawai);
        }

        tbRekapFinger.repaint();
    }

    private LocalDateTime awalWindowPresensi(ImportShift shift) {
        return shift.getJamDatang().isBefore(shift.windowSebelumMasuk()) ? shift.getJamDatang() : shift.windowSebelumMasuk();
    }

    private LocalDateTime akhirWindowPresensi(ImportShift shift) {
        return shift.getJamDatang().isAfter(shift.jadwalPulang) ? shift.getJamDatang() : shift.jadwalPulang;
    }

    private void hapusPresensiShift(Pegawai pegawai, ImportShift shift) {
        Sequel.menghapustfSmc("rekap_presensi", "rekap_presensi.id = ? and rekap_presensi.jam_datang between ? and ?", pegawai.id,
            awalWindowPresensi(shift).format(FORMAT_SQL), akhirWindowPresensi(shift).format(FORMAT_SQL));
    }

    private boolean simpanPresensiShift(Pegawai pegawai, ImportShift shift, String sumber) {
        String asal = null == shift.keteranganTersimpan ? "" : shift.keteranganTersimpan.split(",")[0].trim();
        boolean dikoreksi = shift.dikoreksi() || (null != shift.keteranganTersimpan && shift.keteranganTersimpan.contains(", " + KETERANGAN_DIKOREKSI));

        return Sequel.menyimpantfSmc("rekap_presensi", "id, shift, jam_datang, jam_pulang, status, keterlambatan, durasi, keterangan, photo",
            pegawai.id, shift.shift, shift.getJamDatang().format(FORMAT_SQL), null == shift.getPulang() ? null : shift.getPulang().format(FORMAT_SQL), statusShift(shift),
            keterlambatanShift(shift), tidakLengkap(shift) ? null : formatDurasi(Duration.between(shift.getDatang(), shift.getPulang()).getSeconds()),
            (asal.isEmpty() ? sumber : asal) + (pegawai.bebasScanlog ? ", " + KETERANGAN_BEBAS_SCANLOG : "") + (dikoreksi ? ", " + KETERANGAN_DIKOREKSI : "") +
            (null == shift.getDatang() ? ", " + KETERANGAN_TANPA_MASUK : ""), "");
    }

    private void tampilWindowImport() {
        WindowImportScanlogFingerspot.setSize(internalFrame1.getWidth() - 20, internalFrame1.getHeight() - 20);
        WindowImportScanlogFingerspot.setLocationRelativeTo(internalFrame1);
        WindowImportScanlogFingerspot.setVisible(true);
    }

    private String filterDepartemen() {
        return null == Departemen.getSelectedKey() || "semua".equals(Departemen.getSelectedKey()) ? "" : Departemen.getSelectedKey().toString();
    }

    private String filterStatusKerja() {
        return null == StatusKerja.getSelectedKey() || "semua".equals(StatusKerja.getSelectedKey()) ? "" : StatusKerja.getSelectedKey().toString();
    }

    private boolean importScanlog(List<File> berkas) {
        Component parent = WindowImportScanlogFingerspot.isVisible() ? WindowImportScanlogFingerspot : this;
        parent.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));

        final String departemen = filterDepartemen(), statuskerja = filterStatusKerja();

        Map<String, Pegawai> pegawaiPerPin = new HashMap<>();
        Set<String> pinTerdaftar = new HashSet<>();
        Set<String> scanUnik = new HashSet<>();
        List<String> salinan;

        File berkasDibaca = null;

        try {
            Map<String, Pegawai> pegawaiPerID = loadPegawai(departemen, statuskerja, pegawaiPerPin, pinTerdaftar);

            for (File file : berkas) {
                berkasDibaca = file;

                bacaBerkasScanlog(file, (pin, waktu, mode) -> {
                    Pegawai pegawai = pegawaiPerPin.get(pin);
                    if (null != pegawai && !pegawai.bebasScanlog && scanUnik.add(pin + "|" + waktu + "|" + mode)) {
                        pegawai.scan.add(new ScanFinger(waktu, mode));
                    }
                });
            }

            berkasDibaca = null;

            List<LocalDate> tanggalScan = pegawaiPerID.values().stream()
                .flatMap(pegawai -> pegawai.scan.stream())
                .map(scan -> scan.waktu.toLocalDate())
                .sorted()
                .collect(Collectors.toList());

            if (tanggalScan.isEmpty()) {
                parent.setCursor(Cursor.getDefaultCursor());

                JOptionPane.showMessageDialog(parent, "Tidak ada scan pegawai terdaftar pada berkas yang dipilih..!!");

                return false;
            }

            importAwal = tanggalScan.get(0);
            importAkhir = tanggalScan.get(tanggalScan.size() - 1);

            muatJadwalImport(pegawaiPerID);
            pasangImport(pegawaiPerID);
            salinan = salinBerkasImport(berkas);
        } catch (Exception e) {
            System.out.println("Notif : " + e);

            importAwal = null;
            importAkhir = null;

            prepareImport();

            parent.setCursor(Cursor.getDefaultCursor());

            JOptionPane.showMessageDialog(parent, pesanGagalImport(berkasDibaca, e), "Gagal", JOptionPane.ERROR_MESSAGE);

            return false;
        }

        importDepartemen = departemen;
        importStatusKerja = statuskerja;

        pasangSalinan(salinan);
        tampilLabelImport(berkas.stream().map(File::getName).collect(Collectors.joining(", ")));
        tampilImpor();
        simpanDraft();

        parent.setCursor(Cursor.getDefaultCursor());

        return true;
    }

    private static String pesanGagalImport(File berkas, Exception e) {
        if (null == berkas || e instanceof FileNotFoundException || e instanceof FileSystemException) {
            return "Terjadi kesalahan pada saat mengimport scanlog..!!";
        }

        return "Format berkas " + berkas.getName() + " tidak sesuai ekspor scanlog fingerspot..!!" + (IllegalArgumentException.class == e.getClass() ? "\n\n" + e.getMessage() : "");
    }

    private void bacaBerkasScanlog(File file, PenerimaScanlog penerima) throws Exception {
        try (Workbook workbook = ExcelSMC.openExcel(file)) {
            Sheet sheet = workbook.getSheetAt(0);
            Map<String, Integer> col = new HashMap<>();
            int rowJudul = cariRowJudul(sheet, col);

            for (int i = rowJudul + 1; i <= sheet.getLastRowNum(); i++) {
                Row baris = sheet.getRow(i);
                if (null == baris) {
                    continue;
                }

                String pin = bacaTeks(baris.getCell(col.get("PIN")));
                if (pin.isEmpty()) {
                    continue;
                }

                String mode = bacaTeks(baris.getCell(col.get("MODE")));

                LocalDate tanggal = bacaTanggal(baris.getCell(col.get("TANGGAL")));
                LocalTime jam = bacaJam(baris.getCell(col.get("JAM")));
                if (null == tanggal || null == jam) {
                    continue;
                }

                penerima.terima(pin, LocalDateTime.of(tanggal, jam), mode);
            }
        }
    }

    private File folderSalinan() {
        return new File(berkasDraft().getPath().replaceAll("\\.iyem$", ""));
    }

    private static void hapusFolder(File folder) {
        File[] isi = folder.listFiles();
        if (null != isi) {
            for (File file : isi) {
                file.delete();
            }
        }

        folder.delete();
    }

    private List<String> salinBerkasImport(List<File> berkas) throws Exception {
        File sementara = new File(folderSalinan().getPath() + ".tmp");
        hapusFolder(sementara);
        Files.createDirectories(sementara.toPath());

        List<String> nama = new ArrayList<>();
        for (int i = 0; i < berkas.size(); i++) {
            String tujuan = (i + 1) + "-" + berkas.get(i).getName();
            Files.copy(berkas.get(i).toPath(), new File(sementara, tujuan).toPath(), StandardCopyOption.REPLACE_EXISTING);
            nama.add(tujuan);
        }

        return nama;
    }

    private void pasangSalinan(List<String> nama) {
        File folder = folderSalinan();

        try {
            hapusFolder(folder);
            Files.move(new File(folder.getPath() + ".tmp").toPath(), folder.toPath(), StandardCopyOption.REPLACE_EXISTING);
            berkasSalinan.addAll(nama);
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
    }

    private List<ScanFinger> scanBerkasSalinan(Pegawai pegawai, LocalDate tanggal) throws Exception {
        Set<String> pin = new HashSet<>();
        try (PreparedStatement ps = koneksi.prepareStatement("select mapping_pin_pegawai_smc.pin from mapping_pin_pegawai_smc where mapping_pin_pegawai_smc.id = ?")) {
            ps.setString(1, pegawai.id);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    pin.add(rs.getString(1));
                }
            }
        }

        Set<String> scanUnik = new HashSet<>();
        List<ScanFinger> hasil = new ArrayList<>();
        for (String nama : berkasSalinan) {
            bacaBerkasScanlog(new File(folderSalinan(), nama), (pinScan, waktu, mode) -> {
                if (pin.contains(pinScan) && waktu.toLocalDate().equals(tanggal) && !pegawai.scanSelesai.contains(waktu) && scanUnik.add(pinScan + "|" + waktu + "|" + mode)) {
                    hasil.add(new ScanFinger(waktu, mode));
                }
            });
        }

        return hasil;
    }

    private void resetDetail() {
        if (null != tbScanLog.getCellEditor()) {
            tbScanLog.getCellEditor().stopCellEditing();
        }

        if (detailTersimpan) {
            return;
        }

        if (berkasSalinan.isEmpty()) {
            JOptionPane.showMessageDialog(WindowDetailLogPresensi, "Salinan berkas scanlog untuk draft ini tidak tersedia, reset tidak dapat dilakukan.\nImpor ulang berkas scanlog untuk dapat menggunakan reset..!!");

            return;
        }

        if (JOptionPane.YES_OPTION != JOptionPane.showConfirmDialog(WindowDetailLogPresensi,
            "Kembalikan scan " + pegawaiDetail.nama + " tanggal " + tanggalDetail.format(FORMAT_TANGGAL) + " sesuai berkas scanlog?\n" +
            "Scan tambahan, perubahan mode, scan yang dihapus, koreksi jam, dan perubahan jadwal pada tanggal tersebut akan dibatalkan.",
            "Konfirmasi", JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE)) {
            return;
        }

        List<ScanFinger> asli;
        try {
            asli = scanBerkasSalinan(pegawaiDetail, tanggalDetail);
        } catch (Exception e) {
            System.out.println("Notif : " + e);
            JOptionPane.showMessageDialog(WindowDetailLogPresensi, "Salinan berkas scanlog tidak dapat dibaca, reset dibatalkan..!!", "Gagal", JOptionPane.ERROR_MESSAGE);

            return;
        }

        LocalDateTime awal = tanggalDetail.atStartOfDay(), akhir = tanggalDetail.plusDays(1).atStartOfDay();
        pegawaiDetail.scan.removeIf(scan -> null == scan.kunciRekap && !scan.waktu.isBefore(awal) && scan.waktu.isBefore(akhir));
        if (!pegawaiDetail.bebasScanlog) {
            pegawaiDetail.scan.addAll(asli);
        }
        pegawaiDetail.scan.sort(Comparator.comparing(scan -> scan.waktu));

        for (ImportShift shift : pegawaiDetail.jadwal) {
            boolean hariIni = shift.tanggal.equals(tanggalDetail);

            if (hariIni || (null != shift.datangManual && !shift.datangManual.isBefore(awal) && shift.datangManual.isBefore(akhir))) {
                shift.datangManual = null;
            }

            if (hariIni || (null != shift.pulangManual && !shift.pulangManual.isBefore(awal) && shift.pulangManual.isBefore(akhir))) {
                shift.pulangManual = null;
            }
        }

        for (ImportShift shift : pegawaiDetail.jadwalPada(tanggalDetail)) {
            if (null == shift.kodeAsal) {
                pegawaiDetail.hapusJadwal(shift);
            } else {
                kembalikanShiftAsal(shift);
            }
        }

        for (ImportShift shift : new ArrayList<>(pegawaiDetail.jadwalDihapus)) {
            if (shift.tanggal.equals(tanggalDetail)) {
                pegawaiDetail.jadwalDihapus.remove(shift);
                kembalikanShiftAsal(shift);
                shift.datangManual = null;
                shift.pulangManual = null;
                pegawaiDetail.jadwal.add(shift);
            }
        }

        perbaruiJadwalDetail();
    }

    private void kembalikanShiftAsal(ImportShift shift) {
        if (shift.kodeShift.equals(shift.kodeAsal)) {
            return;
        }

        MasterShift master = cariMasterShift(shift.kodeAsal);
        if (null != master) {
            shift.pakai(master);
        }
    }

    private void tampilLabelImport(String namaBerkas) {
        LBerkas.setText(namaBerkas);
        LBerkas.setToolTipText(namaBerkas);
        LPeriodeImpor.setText(importAwal.format(FORMAT_TANGGAL) + " s.d. " + importAkhir.format(FORMAT_TANGGAL));
    }

    private void muatJadwalImport(Map<String, Pegawai> pegawaiPerID) throws Exception {
        loadJadwal(importAwal.minusDays(1), importAkhir, id -> pegawaiPerID.containsKey(id) ? pegawaiPerID.get(id).jadwal : null);
        loadKeterangan(pegawaiPerID);

        muatKeterlambatan();

        prepareImport();
    }

    private void muatKeterlambatan() {
        toleransi = Sequel.cariIntegerSmc("select set_keterlambatan.toleransi from set_keterlambatan");
        terlambat1 = Sequel.cariIntegerSmc("select set_keterlambatan.terlambat1 from set_keterlambatan");
        terlambat2 = Sequel.cariIntegerSmc("select set_keterlambatan.terlambat2 from set_keterlambatan");
    }

    private void pasangImport(Map<String, Pegawai> pegawaiPerID) {
        for (Pegawai pegawai : pegawaiPerID.values()) {
            pegawai.scan.sort(Comparator.comparing(scan -> scan.waktu));
            pegawai.jadwal.sort(Comparator.comparing(shift -> shift.jadwalMasuk));

            attachScan(pegawai);

            boolean adaJadwal = pegawai.jadwal.stream().anyMatch(shift -> !shift.tanggal.isBefore(importAwal));

            if (adaJadwal || !pegawai.scan.isEmpty()) {
                listImport.add(pegawai);
            }
        }

        listImport.sort(Comparator.comparing(pegawai -> pegawai.nik));
    }

    private File berkasDraft() {
        return new File("./cache/draftimporscanlogsmc-" + String.valueOf(akses.getkode()).replaceAll("[^A-Za-z0-9_-]", "_") + ".iyem");
    }

    private JsonNode bacaDraft() {
        File berkas = berkasDraft();
        if (!berkas.isFile()) {
            return null;
        }

        try {
            JsonNode draft = mapper.readTree(berkas);
            LocalDate.parse(draft.path("awal").asText());
            LocalDate.parse(draft.path("akhir").asText());
            LocalDateTime.parse(draft.path("diubah").asText());

            return draft;
        } catch (Exception e) {
            System.out.println("Notif : " + e);

            return null;
        }
    }

    private void hapusDraft() {
        try {
            Files.deleteIfExists(berkasDraft().toPath());
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }

        hapusFolder(folderSalinan());
    }

    private void simpanDraft() {
        if (null == importAwal || listImport.isEmpty()) {
            return;
        }

        ObjectNode draft = mapper.createObjectNode();
        draft.put("versi", 1);
        draft.put("diubah", LocalDateTime.now().toString());
        draft.put("berkas", LBerkas.getText());
        draft.put("awal", importAwal.toString());
        draft.put("akhir", importAkhir.toString());
        draft.put("departemen", importDepartemen);
        draft.put("statusKerja", importStatusKerja);
        draft.put("dikoreksi", importDikoreksi);

        ArrayNode daftarSalinan = draft.putArray("salinan");
        berkasSalinan.forEach(daftarSalinan::add);

        ArrayNode daftarPegawai = draft.putArray("pegawai");
        for (Pegawai pegawai : listImport) {
            ObjectNode item = daftarPegawai.addObject();
            item.put("id", pegawai.id);

            ArrayNode daftarScan = item.putArray("scan");
            for (ScanFinger scan : pegawai.scan) {
                if (null != scan.kunciRekap) {
                    continue;
                }

                daftarScan.addObject()
                    .put("waktu", scan.waktu.toString())
                    .put("modeMesin", scan.modeMesin)
                    .put("masuk", scan.masuk)
                    .put("tambahan", scan.tambahan);
            }

            ArrayNode daftarKoreksi = item.putArray("koreksi");
            for (ImportShift shift : pegawai.jadwal) {
                if (!shift.kodeShift.equals(shift.kodeAsal) || null != shift.datangManual || null != shift.pulangManual) {
                    tambahKoreksiDraft(daftarKoreksi, shift, shift.kodeShift);
                }
            }

            for (ImportShift shift : pegawai.jadwalDihapus) {
                tambahKoreksiDraft(daftarKoreksi, shift, null);
            }

            ArrayNode daftarSelesai = item.putArray("selesai");
            for (ImportShift shift : pegawai.selesai) {
                daftarSelesai.addObject()
                    .put("tanggal", shift.tanggal.toString())
                    .put("table", shift.table)
                    .put("kodeShift", shift.kodeShift);
            }

            ArrayNode daftarScanSelesai = item.putArray("scanSelesai");
            pegawai.scanSelesai.stream().sorted().forEach(waktu -> daftarScanSelesai.add(waktu.toString()));
        }

        try {
            File berkas = berkasDraft();
            File sementara = new File(berkas.getPath() + ".tmp");
            berkas.getAbsoluteFile().getParentFile().mkdirs();
            mapper.writeValue(sementara, draft);
            Files.move(sementara.toPath(), berkas.toPath(), StandardCopyOption.REPLACE_EXISTING);
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
    }

    private void tambahKoreksiDraft(ArrayNode daftarKoreksi, ImportShift shift, String kodeShift) {
        daftarKoreksi.addObject()
            .put("tanggal", shift.tanggal.toString())
            .put("table", shift.table)
            .put("kodeAsal", shift.kodeAsal)
            .put("kodeShift", kodeShift)
            .put("datang", null == kodeShift || null == shift.datangManual ? null : shift.datangManual.toString())
            .put("pulang", null == kodeShift || null == shift.pulangManual ? null : shift.pulangManual.toString());
    }

    private static String teksDraft(JsonNode node, String kolom) {
        return node.path(kolom).isTextual() ? node.path(kolom).asText() : null;
    }

    private boolean lanjutkanDraft(JsonNode draft) {
        setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));

        List<String> tidakDiterapkan = new ArrayList<>();
        int pegawaiTidakDitemukan = 0;
        String departemen = draft.path("departemen").asText(), statuskerja = draft.path("statusKerja").asText();
        boolean draftRusak = false;

        try {
            Map<String, Pegawai> pegawaiPerID = loadPegawai(departemen, statuskerja, new HashMap<>(), new HashSet<>());
            Map<String, Pegawai> pegawaiDraft = new LinkedHashMap<>();

            draftRusak = true;
            importAwal = LocalDate.parse(draft.path("awal").asText());
            importAkhir = LocalDate.parse(draft.path("akhir").asText());

            for (JsonNode item : draft.path("pegawai")) {
                Pegawai pegawai = pegawaiPerID.get(item.path("id").asText());
                if (null == pegawai) {
                    pegawaiTidakDitemukan++;

                    continue;
                }

                pegawaiDraft.put(pegawai.id, pegawai);
                item.path("scanSelesai").forEach(waktu -> pegawai.scanSelesai.add(LocalDateTime.parse(waktu.asText())));

                if (!pegawai.bebasScanlog) {
                    for (JsonNode scan : item.path("scan")) {
                        String modeMesin = scan.has("modeMesin") ? scan.path("modeMesin").asText() : scan.path("masukMesin").asBoolean() ? MODE_MASUK : MODE_PULANG;
                        ScanFinger scanFinger = new ScanFinger(LocalDateTime.parse(scan.path("waktu").asText()), modeMesin,
                            scan.path("masuk").isBoolean() ? scan.path("masuk").asBoolean() : null, scan.path("tambahan").asBoolean());
                        pegawai.scan.add(scanFinger);
                    }
                }
            }

            draftRusak = false;
            muatJadwalImport(pegawaiDraft);

            for (JsonNode item : draft.path("pegawai")) {
                Pegawai pegawai = pegawaiPerID.get(item.path("id").asText());
                if (null != pegawai) {
                    for (JsonNode koreksi : item.path("koreksi")) {
                        terapkanKoreksiDraft(pegawai, koreksi, tidakDiterapkan);
                    }

                    for (JsonNode selesai : item.path("selesai")) {
                        ImportShift shift = pegawai.jadwalPada(LocalDate.parse(selesai.path("tanggal").asText()), selesai.path("table").asText());
                        if (null != shift) {
                            pegawai.jadwal.remove(shift);
                            pegawai.selesai.add(shift);
                        }
                    }

                    for (ImportShift shift : pegawai.jadwal) {
                        if (shift.tanggal.isBefore(importAwal) && null != shift.pulangManual && !hubungkanPresensiSebelumPeriode(pegawai, shift)) {
                            shift.pulangManual = null;
                            tidakDiterapkan.add(pegawai.nik + " " + pegawai.nama + ", " + shift.tanggal.format(FORMAT_TANGGAL) + ": presensi sebelum periode impor sudah berubah, pemindahan scan tidak diterapkan");
                        }
                    }
                }
            }

            pasangImport(pegawaiDraft);
        } catch (Exception e) {
            System.out.println("Notif : " + e);

            importAwal = null;
            importAkhir = null;

            prepareImport();

            setCursor(Cursor.getDefaultCursor());

            JOptionPane.showMessageDialog(this, draftRusak ? "Draft import scanlog rusak, silahkan import ulang berkas scanlog..!!" : "Terjadi kesalahan pada saat mengimport scanlog..!!", "Gagal", JOptionPane.ERROR_MESSAGE);

            return false;
        }

        importDepartemen = departemen;
        importStatusKerja = statuskerja;
        importDikoreksi = draft.path("dikoreksi").asBoolean(true);
        draft.path("salinan").forEach(nama -> berkasSalinan.add(nama.asText()));

        tampilLabelImport(draft.path("berkas").asText());
        tampilImpor();
        simpanDraft();

        setCursor(Cursor.getDefaultCursor());

        if (0 < pegawaiTidakDitemukan || !tidakDiterapkan.isEmpty()) {
            StringBuilder pesan = new StringBuilder("Draft dilanjutkan dengan jadwal dan izin/cuti terbaru, tetapi:");
            if (0 < pegawaiTidakDitemukan) {
                pesan.append("\n- ").append(pegawaiTidakDitemukan).append(" pegawai sudah tidak terdaftar, scan-nya tidak dimuat");
            }

            tidakDiterapkan.stream().limit(20).forEach(item -> pesan.append("\n- ").append(item));
            if (20 < tidakDiterapkan.size()) {
                pesan.append("\n- dan ").append(tidakDiterapkan.size() - 20).append(" koreksi lainnya");
            }

            JOptionPane.showMessageDialog(this, pesan.toString(), "Draft Import Scanlog", JOptionPane.WARNING_MESSAGE);
        }

        return true;
    }

    private void terapkanKoreksiDraft(Pegawai pegawai, JsonNode koreksi, List<String> tidakDiterapkan) {
        LocalDate tanggal = LocalDate.parse(koreksi.path("tanggal").asText());
        String table = koreksi.path("table").asText(), kodeAsal = teksDraft(koreksi, "kodeAsal"), kodeShift = teksDraft(koreksi, "kodeShift");
        String keterangan = pegawai.nik + " " + pegawai.nama + ", " + tanggal.format(FORMAT_TANGGAL) + (TABLE_JADWAL_TAMBAHAN.equals(table) ? " (jadwal tambahan)" : "");

        ImportShift shift = pegawai.jadwalPada(tanggal, table);
        if (!Objects.equals(kodeAsal, null == shift ? null : shift.kodeAsal)) {
            tidakDiterapkan.add(keterangan + ": jadwal sudah diubah di luar impor, koreksi hari itu tidak diterapkan");

            return;
        }

        if (!Objects.equals(kodeAsal, kodeShift)) {
            if (null == kodeShift) {
                pegawai.hapusJadwal(shift);

                return;
            }

            MasterShift master = cariMasterShift(kodeShift);
            if (null == master) {
                tidakDiterapkan.add(keterangan + ": shift " + kodeShift + " sudah tidak ada, koreksi hari itu tidak diterapkan");

                return;
            }

            if (null == shift) {
                pegawai.tambahJadwal(tanggal, table, master);
                shift = pegawai.jadwalPada(tanggal, table);
            } else {
                shift.pakai(master);
            }
        }

        String datang = teksDraft(koreksi, "datang"), pulang = teksDraft(koreksi, "pulang");
        shift.datangManual = null == datang ? null : LocalDateTime.parse(datang);
        shift.pulangManual = null == pulang ? null : LocalDateTime.parse(pulang);
    }

    private Map<String, Pegawai> loadPegawai(String departemen, String statuskerja, Map<String, Pegawai> pegawaiPerPin, Set<String> pinTerdaftar) throws Exception {
        Map<String, Pegawai> pegawaiPerId = new LinkedHashMap<>();

        try (PreparedStatement ps = koneksi.prepareStatement(
            "select mapping_pin_pegawai_smc.pin, pegawai.id, pegawai.nik, pegawai.nama, departemen.nama as departemen, pegawai.departemen as dep_id, pegawai.stts_kerja, pegawai.stts_aktif, stts_kerja.bebas_scanlog " +
            "from mapping_pin_pegawai_smc inner join pegawai on pegawai.id = mapping_pin_pegawai_smc.id inner join departemen on departemen.dep_id = pegawai.departemen left join stts_kerja on stts_kerja.stts = pegawai.stts_kerja"
        )) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    pinTerdaftar.add(rs.getString("pin"));
                    if ("KELUAR".equals(rs.getString("stts_aktif")) || (!departemen.isBlank() && !departemen.equals(rs.getString("dep_id"))) ||
                         (!statuskerja.isBlank() && !statuskerja.equals(rs.getString("stts_kerja")))) {
                        continue;
                    }

                    Pegawai pegawai = pegawaiPerId.get(rs.getString("id"));
                    if (null == pegawai) {
                        pegawai = new Pegawai(rs.getString("id"), rs.getString("nik"), rs.getString("nama"), rs.getString("departemen"), "Ya".equals(rs.getString("bebas_scanlog")));
                        pegawaiPerId.put(pegawai.id, pegawai);
                    }

                    pegawaiPerPin.put(rs.getString("pin"), pegawai);
                }
            }
        }

        try (PreparedStatement ps = koneksi.prepareStatement(
            "select pegawai.id, pegawai.nik, pegawai.nama, departemen.nama as departemen from pegawai inner join departemen on departemen.dep_id = pegawai.departemen " +
            "inner join stts_kerja on stts_kerja.stts = pegawai.stts_kerja where stts_kerja.bebas_scanlog = 'Ya' and pegawai.stts_aktif != 'KELUAR' " +
            (departemen.isBlank() ? "" : "and pegawai.departemen = ? ") + (statuskerja.isBlank() ? "" : "and pegawai.stts_kerja = ? ")
        )) {
            int i = 1;
            if (!departemen.isBlank()) {
                ps.setString(i++, departemen);
            }
            if (!statuskerja.isBlank()) {
                ps.setString(i++, statuskerja);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    pegawaiPerId.putIfAbsent(rs.getString("id"), new Pegawai(rs.getString("id"), rs.getString("nik"), rs.getString("nama"), rs.getString("departemen"), true));
                }
            }
        }

        return pegawaiPerId;
    }

    private void loadJadwal(LocalDate awal, LocalDate akhir, Function<String, List<ImportShift>> jadwalPegawai) throws Exception {
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select jadwal.id, jadwal.tanggal, jadwal.tabel, jadwal.kode_shift, jam_masuk_smc.nama_shift, jam_masuk_smc.jam_masuk, jam_masuk_smc.jam_pulang, set_kode_shift_smc.shift from (" +
            "select jadwal_pegawai_smc.id, jadwal_pegawai_smc.tanggal, jadwal_pegawai_smc.kode_shift, 'jadwal_pegawai_smc' as tabel from jadwal_pegawai_smc where jadwal_pegawai_smc.tanggal between ? and ? union all " +
            "select jadwal_tambahan_smc.id, jadwal_tambahan_smc.tanggal, jadwal_tambahan_smc.kode_shift, 'jadwal_tambahan_smc' as tabel from jadwal_tambahan_smc where jadwal_tambahan_smc.tanggal between ? and ?) as jadwal " +
            "inner join jam_masuk_smc on jam_masuk_smc.kode_shift = jadwal.kode_shift left join set_kode_shift_smc on set_kode_shift_smc.kode_shift = jadwal.kode_shift"
        )) {
            ps.setString(1, awal.toString());
            ps.setString(2, akhir.toString());
            ps.setString(3, awal.toString());
            ps.setString(4, akhir.toString());

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    List<ImportShift> jadwal = jadwalPegawai.apply(rs.getString("id"));
                    if (null == jadwal) {
                        continue;
                    }

                    MasterShift master = new MasterShift(rs.getString("kode_shift"), rs.getString("nama_shift"), rs.getString("shift"), rs.getTime("jam_masuk").toLocalTime(), rs.getTime("jam_pulang").toLocalTime());
                    jadwal.add(new ImportShift(rs.getDate("tanggal").toLocalDate(), rs.getString("tabel"), master.kodeShift, master));
                }
            }
        }
    }

    private void refreshMappingShift() {
        Map<String, String> mapping = new HashMap<>();

        try (PreparedStatement ps = koneksi.prepareStatement("select set_kode_shift_smc.kode_shift, set_kode_shift_smc.shift from set_kode_shift_smc")) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    mapping.put(rs.getString("kode_shift"), rs.getString("shift"));
                }
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);

            return;
        }

        for (Pegawai pegawai : listImport) {
            pegawai.jadwal.forEach(shift -> shift.shift = mapping.get(shift.kodeShift));
            pegawai.jadwalDihapus.forEach(shift -> shift.shift = mapping.get(shift.kodeShift));
        }

        tbRekapFinger.repaint();
    }

    private MasterShift cariMasterShift(String kode) {
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select jam_masuk_smc.kode_shift, jam_masuk_smc.nama_shift, jam_masuk_smc.jam_masuk, jam_masuk_smc.jam_pulang, set_kode_shift_smc.shift from jam_masuk_smc " +
            "left join set_kode_shift_smc on set_kode_shift_smc.kode_shift = jam_masuk_smc.kode_shift where jam_masuk_smc.kode_shift = ?"
        )) {
            ps.setString(1, kode);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new MasterShift(rs.getString("kode_shift"), rs.getString("nama_shift"), rs.getString("shift"), rs.getTime("jam_masuk").toLocalTime(), rs.getTime("jam_pulang").toLocalTime());
                }
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }

        return null;
    }

    private void loadKeterangan(Map<String, Pegawai> pegawaiPerID) throws Exception {
        Map<String, Pegawai> pegawaiPerNIK = new HashMap<>();
        pegawaiPerID.values().forEach(pegawai -> pegawaiPerNIK.put(pegawai.nik, pegawai));

        loadIzinCuti(importAwal, importAkhir, nik -> pegawaiPerNIK.containsKey(nik) ? pegawaiPerNIK.get(nik).keterangan : null);

        hariLibur.clear();
        try (PreparedStatement ps = koneksi.prepareStatement("select set_hari_libur.tanggal from set_hari_libur where set_hari_libur.tanggal between ? and ?")) {
            ps.setString(1, importAwal.toString());
            ps.setString(2, importAkhir.toString());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    hariLibur.add(rs.getDate(1).toLocalDate());
                }
            }
        }
    }

    private void loadIzinCuti(LocalDate awal, LocalDate akhir, Function<String, Map<LocalDate, String>> keteranganPegawai) throws Exception {
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select pengajuan_izin_smc.nik, pengajuan_izin_smc.tanggal_izin, pengajuan_izin_smc.normatif from pengajuan_izin_smc " +
            "where pengajuan_izin_smc.status = 'Disetujui' and pengajuan_izin_smc.urgensi = 'Tidak Masuk Kerja' and pengajuan_izin_smc.tanggal_izin between ? and ?"
        )) {
            ps.setString(1, awal.toString());
            ps.setString(2, akhir.toString());

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<LocalDate, String> keterangan = keteranganPegawai.apply(rs.getString("nik"));
                    if (null != keterangan) {
                        tambahKeterangan(keterangan, rs.getDate("tanggal_izin").toLocalDate(), "Ya".equals(rs.getString("normatif")) ? "N" : "I");
                    }
                }
            }
        }

        try (PreparedStatement ps = koneksi.prepareStatement(
            "select pengajuan_cuti.nik, pengajuan_cuti.tanggal_awal, pengajuan_cuti.tanggal_akhir from pengajuan_cuti " +
            "where pengajuan_cuti.status = 'Disetujui' and pengajuan_cuti.tanggal_awal <= ? and pengajuan_cuti.tanggal_akhir >= ?"
        )) {
            ps.setString(1, akhir.toString());
            ps.setString(2, awal.toString());

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<LocalDate, String> keterangan = keteranganPegawai.apply(rs.getString("nik"));
                    if (null == keterangan) {
                        continue;
                    }
                    LocalDate tanggalAwal = rs.getDate("tanggal_awal").toLocalDate(), tanggalAkhir = rs.getDate("tanggal_akhir").toLocalDate();
                    for (LocalDate tgl = tanggalAwal.isBefore(awal) ? awal : tanggalAwal; !tgl.isAfter(tanggalAkhir) && !tgl.isAfter(akhir); tgl = tgl.plusDays(1)) {
                        tambahKeterangan(keterangan, tgl, "C");
                    }
                }
            }
        }
    }

    private void tambahKeterangan(Map<LocalDate, String> keterangan, LocalDate tanggal, String kode) {
        keterangan.merge(tanggal, kode, (lama, baru) -> "NCI".indexOf(lama) <= "NCI".indexOf(baru) ? lama : baru);
    }

    private void attachScan(Pegawai pegawai) {
        pegawai.scan.forEach(scan -> {
            scan.dipakai = "";
            scan.shift = null;
        });

        for (ImportShift shift : pegawai.jadwal) {
            shift.datang = null;
            shift.gandaLuarJadwal = false;
            shift.modeOtomatis = false;
            shift.pulang = null;
            shift.scanDatang = null;
            shift.scanPulang = null;
        }

        if (pegawai.bebasScanlog) {
            for (ImportShift shift : pegawai.jadwal) {
                if (!shift.tanggal.isBefore(awalPasang(pegawai)) && !pegawai.keterangan.containsKey(shift.tanggal)) {
                    shift.datang = shift.jadwalMasuk;
                    shift.pulang = shift.jadwalPulang;
                }
            }

            return;
        }

        for (ImportShift shift : pegawai.jadwal) {
            klaimScanKoreksi(pegawai, shift, shift.datangManual, true);
            klaimScanKoreksi(pegawai, shift, shift.pulangManual, false);
        }

        for (ScanFinger scan : pegawai.scan) {
            ImportShift shift = scan.tersimpan;
            if (null == shift || !scan.dipakai.isEmpty() || !pegawai.jadwal.contains(shift)) {
                continue;
            }

            boolean masuk = Boolean.TRUE.equals(scan.masuk);
            if (masuk ? null == shift.datangManual && null == shift.scanDatang : null == shift.pulangManual && null == shift.scanPulang) {
                pakaiScan(scan, shift, masuk);
            }
        }

        for (int i = 0; i < pegawai.jadwal.size(); i++) {
            ImportShift shift = pegawai.jadwal.get(i);

            if (null == shift.datangManual && null == shift.scanDatang && !shift.tanggal.isBefore(awalPasang(pegawai))) {
                LocalDateTime dari = shift.windowSebelumMasuk();
                if (0 < i && pegawai.jadwal.get(i - 1).jadwalMasuk.isAfter(dari)) {
                    dari = pegawai.jadwal.get(i - 1).jadwalMasuk;
                }

                ScanFinger scan = cariScan(pegawai, true, dari, shift.jadwalPulang, false);
                if (null != scan) {
                    pakaiScan(scan, shift, true);
                }
            }
        }

        attachScanLuarJadwal(pegawai);

        for (int i = 0; i < pegawai.jadwal.size(); i++) {
            ImportShift shift = pegawai.jadwal.get(i);
            if (null != shift.pulangManual || null != shift.scanPulang) {
                continue;
            }

            LocalDateTime dasar = null == shift.getDatang() ? shift.jadwalMasuk : shift.getDatang();
            LocalDateTime batas = shift.windowSetelahPulang();

            ImportShift sebelumnya = 0 < i ? pegawai.jadwal.get(i - 1) : null;
            if (null != sebelumnya && null != sebelumnya.getPulang() && sebelumnya.getPulang().isAfter(dasar)) {
                dasar = sebelumnya.getPulang();
            }

            ImportShift berikutnya = i + 1 < pegawai.jadwal.size() ? pegawai.jadwal.get(i + 1) : null;
            if (null != berikutnya && null != berikutnya.getDatang() && berikutnya.getDatang().isBefore(batas)) {
                batas = berikutnya.getDatang();
            }

            LocalDateTime batasLanjut = null;
            if (null != shift.getDatang()) {
                batasLanjut = shift.getDatang().plusHours(24);

                LocalDateTime awalBerikutnya = null == berikutnya ? null : null == berikutnya.getDatang() ? berikutnya.jadwalMasuk : berikutnya.getDatang();
                if (null != awalBerikutnya && awalBerikutnya.isBefore(batasLanjut)) {
                    batasLanjut = awalBerikutnya;
                }
            }

            ScanFinger scan = cariScan(pegawai, false, dasar.plusSeconds(1), batas, true);
            if (null == scan && null != batasLanjut) {
                scan = cariScan(pegawai, false, dasar.plusSeconds(1), batasLanjut, true);
            }

            if (null == scan) {
                continue;
            }

            if (null == batasLanjut) {
                pakaiScan(scan, shift, false);

                continue;
            }

            List<ScanFinger> ganda = scanGanda(pegawai, scan, true, dasar.plusSeconds(1), scan.waktu);
            ScanFinger terawal = ganda.isEmpty() ? scan : ganda.remove(ganda.size() - 1);
            if (scan != terawal) {
                ganda.add(scan);
            }

            ganda.addAll(scanGanda(pegawai, scan, false, scan.waktu, batasLanjut));

            pakaiScan(terawal, shift, false);
            ganda.forEach(item -> tandaiScanGanda(item, shift, false));
        }

        serapScanTetangga(pegawai);

        for (ImportShift shift : pegawai.jadwal) {
            if (null != shift.scanDatang && null == shift.datangManual && null != shift.getPulang()) {
                scanGanda(pegawai, shift.scanDatang, false, shift.scanDatang.waktu, shift.getPulang()).forEach(item -> tandaiScanGanda(item, shift, true));
            }
        }

        for (ImportShift shift : pegawai.jadwal) {
            if (!shift.tanggal.isBefore(awalPasang(pegawai))) {
                koreksiModeOtomatis(pegawai, shift);
            }
        }

        serapScanTetangga(pegawai);
        tandaiGandaLuarJadwal(pegawai);
    }

    private void serapScanTetangga(Pegawai pegawai) {
        for (ImportShift shift : pegawai.jadwal) {
            if (!shift.tanggal.isBefore(awalPasang(pegawai)) && null != shift.getDatang() && null != shift.getPulang()) {
                serapScanTetangga(pegawai, shift, true);
                serapScanTetangga(pegawai, shift, false);
            }
        }
    }

    private void serapScanTetangga(Pegawai pegawai, ImportShift shift, boolean datang) {
        ScanFinger dipakai = datang ? shift.scanDatang : shift.scanPulang;
        if (null == dipakai || null != (datang ? shift.datangManual : shift.pulangManual)) {
            return;
        }

        String sisi = datang ? "Datang " : "Pulang ";
        List<ScanFinger> kelompok = pegawai.scan.stream()
            .filter(item -> item.shift == shift && item.dipakai.startsWith(sisi) && !item.dipakai.endsWith(" (koreksi)"))
            .collect(Collectors.toList());
        int awal = pegawai.scan.indexOf(kelompok.get(0)), akhir = pegawai.scan.indexOf(kelompok.get(kelompok.size() - 1));
        boolean diserap = false, bedaMode = false, lanjut = true;

        while (lanjut) {
            lanjut = false;

            for (int i : new int[] {awal - 1, akhir + 1}) {
                if (0 > i || i >= pegawai.scan.size()) {
                    continue;
                }

                ScanFinger lain = pegawai.scan.get(i), dekat = pegawai.scan.get(i < awal ? awal : akhir);
                if (lain.dipakai.isEmpty() && null == lain.kunciRekap && 0 >= Duration.between(dekat.waktu, lain.waktu).abs().compareTo(Duration.ofMinutes(30))) {
                    tandaiScanGanda(lain, shift, datang);
                    bedaMode = bedaMode || !Boolean.valueOf(datang).equals(lain.masuk);
                    awal = Math.min(awal, i);
                    akhir = Math.max(akhir, i);
                    diserap = true;
                    lanjut = true;
                }
            }
        }

        ScanFinger terawal = pegawai.scan.get(awal);
        if (diserap && terawal != dipakai) {
            tandaiScanGanda(dipakai, shift, datang);
            pakaiScan(terawal, shift, datang);
        }

        if (bedaMode) {
            shift.modeOtomatis = true;
        }
    }

    private void koreksiModeOtomatis(Pegawai pegawai, ImportShift shift) {
        if (null != shift.datangManual || null != shift.pulangManual || (null == shift.scanDatang) == (null == shift.scanPulang)) {
            return;
        }

        boolean masuk = null != shift.scanDatang;
        ScanFinger scan = masuk ? shift.scanDatang : shift.scanPulang;
        LocalDateTime dari = shift.jadwalMasuk.minusHours(3), sampai = shift.jadwalPulang.plusHours(3).plusSeconds(1);

        List<ScanFinger> rangkaian = scanGanda(pegawai, scan, true, dari, sampai);
        Collections.reverse(rangkaian);
        rangkaian.add(scan);
        rangkaian.addAll(scanGanda(pegawai, scan, false, dari, sampai));

        LocalDateTime tengah = shift.jadwalMasuk.plus(Duration.between(shift.jadwalMasuk, shift.jadwalPulang).dividedBy(2));
        ScanFinger pinjaman = null;
        if (rangkaian.stream().allMatch(item -> masuk == item.waktu.isBefore(tengah))) {
            pinjaman = scanPinjaman(pegawai, shift, rangkaian.get(masuk ? rangkaian.size() - 1 : 0), masuk);
            if (null == pinjaman) {
                return;
            }

            rangkaian.add(masuk ? rangkaian.size() : 0, pinjaman);
        }

        List<ScanFinger> awal = rangkaian.stream().filter(item -> item.waktu.isBefore(tengah)).collect(Collectors.toList());
        List<ScanFinger> akhir = rangkaian.stream().filter(item -> !item.waktu.isBefore(tengah)).collect(Collectors.toList());
        LocalDateTime tepi = masuk ? shift.jadwalPulang : shift.jadwalMasuk;

        if (awal.isEmpty() || akhir.isEmpty() || (masuk ? akhir : awal).stream().anyMatch(item -> 0 < Duration.between(tepi, item.waktu).abs().compareTo(Duration.ofHours(3)))) {
            return;
        }

        if (null != pinjaman) {
            lepasPinjaman(pegawai, pinjaman);
        }

        scan.dipakai = "";
        scan.shift = null;
        shift.datang = null;
        shift.pulang = null;
        shift.scanDatang = null;
        shift.scanPulang = null;

        pakaiScan(awal.get(0), shift, true);
        pakaiScan(akhir.get(0), shift, false);
        awal.subList(1, awal.size()).forEach(item -> tandaiScanGanda(item, shift, true));
        akhir.subList(1, akhir.size()).forEach(item -> tandaiScanGanda(item, shift, false));

        shift.modeOtomatis = true;
    }

    private ScanFinger scanPinjaman(Pegawai pegawai, ImportShift shift, ScanFinger ujung, boolean maju) {
        int posisi = pegawai.scan.indexOf(ujung) + (maju ? 1 : -1);
        if (null == ujung.masuk || 0 > posisi || posisi >= pegawai.scan.size()) {
            return null;
        }

        ScanFinger lain = pegawai.scan.get(posisi);
        ImportShift tetangga = lain.shift;
        String sisi = maju ? "Datang " : "Pulang ";
        if (null == tetangga || shift == tetangga || null != lain.kunciRekap || !ujung.masuk.equals(lain.masuk) || !lain.dipakai.startsWith(sisi) || null != (maju ? tetangga.datangManual : tetangga.pulangManual)) {
            return null;
        }

        boolean adaGanda = pegawai.scan.stream().anyMatch(item -> item != lain && item.shift == tetangga && item.dipakai.startsWith(sisi) && item.dipakai.endsWith(" (ganda)"));

        return lain == (maju ? tetangga.scanDatang : tetangga.scanPulang) && !adaGanda ? null : lain;
    }

    private void lepasPinjaman(Pegawai pegawai, ScanFinger pinjaman) {
        ImportShift tetangga = pinjaman.shift;
        boolean datang = pinjaman.dipakai.startsWith("Datang ");
        String sisi = datang ? "Datang " : "Pulang ";

        pinjaman.dipakai = "";
        pinjaman.shift = null;

        if (pinjaman == (datang ? tetangga.scanDatang : tetangga.scanPulang)) {
            pegawai.scan.stream()
                .filter(item -> item.shift == tetangga && item.dipakai.startsWith(sisi) && item.dipakai.endsWith(" (ganda)"))
                .findFirst()
                .ifPresent(item -> pakaiScan(item, tetangga, datang));

            tetangga.modeOtomatis = true;
        }
    }

    private List<ScanFinger> scanGanda(Pegawai pegawai, ScanFinger scan, boolean mundur, LocalDateTime dari, LocalDateTime sampai) {
        List<ScanFinger> hasil = new ArrayList<>();
        int posisi = pegawai.scan.indexOf(scan);
        if (null == scan.masuk || -1 == posisi) {
            return hasil;
        }

        for (int i = mundur ? posisi - 1 : posisi + 1; 0 <= i && i < pegawai.scan.size(); i += mundur ? -1 : 1) {
            ScanFinger lain = pegawai.scan.get(i);
            if (!scan.masuk.equals(lain.masuk) || !lain.dipakai.isEmpty() || lain.waktu.isBefore(dari) || !lain.waktu.isBefore(sampai)) {
                break;
            }

            hasil.add(lain);
        }

        return hasil;
    }

    private void tandaiScanGanda(ScanFinger scan, ImportShift shift, boolean datang) {
        scan.dipakai = (datang ? "Datang " : "Pulang ") + namaShiftScan(shift) + " (ganda)";
        scan.shift = shift;
    }

    private void tandaiGandaLuarJadwal(Pegawai pegawai) {
        for (ScanFinger scan : pegawai.scan) {
            ImportShift shift = scan.shift;
            if (null == shift || !scan.dipakai.endsWith(" (ganda)")) {
                continue;
            }

            boolean datang = scan.dipakai.startsWith("Datang ");
            ScanFinger dipakai = datang ? shift.scanDatang : shift.scanPulang;
            if (null != dipakai && shift.dalamWindow(dipakai.waktu, datang) && !shift.dalamWindow(scan.waktu, datang)) {
                shift.gandaLuarJadwal = true;
            }
        }
    }

    private LocalDate awalPasang(Pegawai pegawai) {
        return null == pegawai.awalPasang ? importAwal : pegawai.awalPasang;
    }

    private void attachScanLuarJadwal(Pegawai pegawai) {
        for (ScanFinger scan : pegawai.scan) {
            if (!Boolean.TRUE.equals(scan.masuk) || !scan.dipakai.isEmpty()) {
                continue;
            }

            ImportShift jadwalTerdekat = pegawai.jadwalPada(scan.waktu.toLocalDate()).stream()
                .min(Comparator.comparingLong(shift -> Math.abs(Duration.between(shift.jadwalMasuk, scan.waktu).getSeconds())))
                .orElse(null);

            if (null != jadwalTerdekat && null == jadwalTerdekat.getDatang()) {
                pakaiScan(scan, jadwalTerdekat, true);
            }
        }
    }

    private void pakaiScan(ScanFinger scan, ImportShift shift, boolean datang) {
        scan.dipakai = (datang ? "Datang " : "Pulang ") + namaShiftScan(shift);
        scan.shift = shift;

        if (datang) {
            shift.datang = scan.waktu;
            shift.scanDatang = scan;
        } else {
            shift.pulang = scan.waktu;
            shift.scanPulang = scan;
        }
    }

    private void klaimScanKoreksi(Pegawai pegawai, ImportShift shift, LocalDateTime koreksi, boolean datang) {
        if (null == koreksi) {
            return;
        }

        LocalDateTime menit = koreksi.truncatedTo(ChronoUnit.MINUTES);
        for (ScanFinger scan : pegawai.scan) {
            if (scan.dipakai.isEmpty() && scan.waktu.truncatedTo(ChronoUnit.MINUTES).equals(menit)) {
                scan.dipakai = (datang ? "Datang " : "Pulang ") + namaShiftScan(shift) + " (koreksi)";
                scan.shift = shift;

                return;
            }
        }
    }

    private String namaShiftScan(ImportShift shift) {
        return shift.kodeShift + " " + shift.tanggal.format(FORMAT_KOLOM);
    }

    private ScanFinger cariScan(Pegawai pegawai, boolean masuk, LocalDateTime dari, LocalDateTime sampai, boolean terakhir) {
        ScanFinger hasil = null;
        for (ScanFinger scan : pegawai.scan) {
            if ((null == scan.masuk || masuk == scan.masuk) && scan.dipakai.isEmpty() && !scan.waktu.isBefore(dari) && scan.waktu.isBefore(sampai)) {
                hasil = scan;
                if (!terakhir) {
                    return hasil;
                }
            }
        }
        return hasil;
    }

    private boolean perluDikoreksi(Pegawai pegawai, ImportShift shift) {
        return (!masalahShift(shift).isEmpty() && !bolehTidakLengkap(shift)) || 0 < jumlahScanTidakTerpakai(pegawai, shift.tanggal);
    }

    private String masalahShift(ImportShift shift) {
        if (shift.kosong()) {
            return "";
        }

        if (null == shift.getDatang()) {
            return "Tidak ada scan masuk";
        }

        if (null == shift.getPulang()) {
            return "Tidak ada scan pulang";
        }

        if (!shift.getPulang().isAfter(shift.getDatang())) {
            return "Jam pulang tidak setelah jam datang";
        }

        if (null == shift.shift || shift.shift.isBlank()) {
            return "Kode shift " + shift.kodeShift + " belum dimapping ke shift presensi";
        }

        return "";
    }

    private static Boolean modeScan(String mode) {
        String teks = null == mode ? "" : mode.trim();

        return MODE_MASUK.equalsIgnoreCase(teks) ? Boolean.TRUE : MODE_PULANG.equalsIgnoreCase(teks) ? Boolean.FALSE : null;
    }

    private static String teksMode(Boolean masuk) {
        return null == masuk ? MODE_BEBAS : masuk ? MODE_MASUK : MODE_PULANG;
    }

    private static String modeMesin(ScanFinger scan) {
        return scan.tambahan ? MODE_TAMBAHAN : null != scan.kunciRekap ? MODE_TERSIMPAN : scan.modeMesin.isBlank() ? "-" : scan.modeMesin;
    }

    private static boolean sebagaiMasuk(ScanFinger scan) {
        if (null != scan.masuk) {
            return scan.masuk;
        }

        return null == scan.shift || scan == scan.shift.scanDatang || scan.dipakai.startsWith("Datang");
    }

    private boolean tidakLengkapTepi(ImportShift shift) {
        return null != importAwal && null != shift.shift && !shift.shift.isBlank() && (
            (shift.tanggal.equals(importAwal) && null == shift.getDatang() && null != shift.getPulang()) ||
            (shift.tanggal.equals(importAkhir) && null != shift.getDatang() && null == shift.getPulang())
        );
    }

    private boolean shiftOranye(Pegawai pegawai, ImportShift shift) {
        return (!masalahShift(shift).isEmpty() && !tidakLengkapTepi(shift)) || 0 < jumlahScanTidakTerpakai(pegawai, shift.tanggal);
    }

    private String alasanKoreksi(Pegawai pegawai, ImportShift shift) {
        long tidakTerpakai = jumlahScanTidakTerpakai(pegawai, shift.tanggal);
        String masalah = tidakLengkapTepi(shift) ? "" : masalahShift(shift).toLowerCase();

        return masalah + (0 == tidakTerpakai ? "" : (masalah.isEmpty() ? "" : ", ") + tidakTerpakai + " scan tidak terpakai");
    }

    private boolean tidakLengkap(ImportShift shift) {
        return !shift.kosong() && (null == shift.getDatang() || null == shift.getPulang());
    }

    private boolean bolehTidakLengkap(ImportShift shift) {
        return tidakLengkap(shift) && null != shift.shift && !shift.shift.isBlank();
    }

    private long detikTerlambat(ImportShift shift) {
        return Duration.between(shift.jadwalMasuk, shift.getJamDatang()).getSeconds();
    }

    private String statusShift(ImportShift shift) {
        long terlambat = detikTerlambat(shift);
        String status = (terlambat > terlambat2 * 60L) ? "Terlambat II"
            : (terlambat > terlambat1 * 60L) ? "Terlambat I"
            : (terlambat > toleransi * 60L) ? "Terlambat Toleransi"
            : "Tepat Waktu";

        return status + (null != shift.getPulang() && shift.getPulang().isBefore(shift.jadwalPulang) ? " & PSW" : "");
    }

    private String keterlambatanShift(ImportShift shift) {
        long terlambat = detikTerlambat(shift);
        return terlambat > toleransi * 60L ? formatDurasi(terlambat) : "";
    }

    private static String formatDurasi(long detik) {
        return String.format("%02d:%02d:%02d", detik / 3600, detik % 3600 / 60, detik % 60);
    }

    private static String formatJam(LocalDateTime waktu) {
        return null == waktu ? JAM_KOSONG : waktu.format(FORMAT_JAM);
    }

    private static String rentangJam(LocalDateTime datang, LocalDateTime pulang) {
        return formatJam(datang) + " - " + formatJam(pulang);
    }

    private LocalDateTime masukLuarJadwal(Pegawai pegawai, LocalDate tanggal) {
        return pegawai.scan.stream()
            .filter(scan -> !Boolean.FALSE.equals(scan.masuk) && scan.dipakai.isEmpty() && scan.waktu.toLocalDate().equals(tanggal))
            .map(scan -> scan.waktu)
            .findFirst()
            .orElse(null);
    }

    private LocalDateTime pulangLuarJadwal(Pegawai pegawai, LocalDate tanggal) {
        return pegawai.scan.stream()
            .filter(scan -> !Boolean.TRUE.equals(scan.masuk) && scan.dipakai.isEmpty() && scan.waktu.toLocalDate().equals(tanggal))
            .map(scan -> scan.waktu)
            .reduce((awal, akhir) -> akhir)
            .orElse(null);
    }

    private boolean luarJadwalTidakLengkap(Pegawai pegawai, LocalDate tanggal) {
        LocalDateTime masuk = masukLuarJadwal(pegawai, tanggal);
        LocalDateTime pulang = pulangLuarJadwal(pegawai, tanggal);

        return (null == masuk) != (null == pulang) || (null != masuk && !pulang.isAfter(masuk));
    }

    private String teksSel(Pegawai pegawai, LocalDate tanggal) {
        String tersimpan = pegawai.selesai.stream()
            .filter(shift -> shift.tanggal.equals(tanggal))
            .map(shift -> "[" + shift.kodeShift + "] " + MODE_TERSIMPAN)
            .collect(Collectors.joining(", "));

        List<ImportShift> jadwal = pegawai.jadwalPada(tanggal);
        if (jadwal.isEmpty()) {
            LocalDateTime masuk = masukLuarJadwal(pegawai, tanggal);
            LocalDateTime pulang = pulangLuarJadwal(pegawai, tanggal);

            if (null == masuk && null == pulang) {
                return !tersimpan.isEmpty() ? tersimpan : pegawai.keterangan.containsKey(tanggal) ? labelKeterangan(pegawai.keterangan.get(tanggal)) : "";
            }

            return rentangJam(masuk, pulang) + (tersimpan.isEmpty() ? "" : ", " + tersimpan);
        }

        String keterangan = pegawai.keterangan.get(tanggal);

        return jadwal.stream()
            .map(shift -> "[" + shift.kodeShift + "] " +
                (shift.kosong() && null != keterangan ? labelKeterangan(keterangan) : rentangJam(shift.getDatang(), shift.getPulang())) +
                (shift.dikoreksi() || shift.gandaLuarJadwal || shift.modeOtomatis ? "*" : ""))
            .collect(Collectors.joining(", ")) + (tersimpan.isEmpty() ? "" : ", " + tersimpan);
    }

    private String labelKeterangan(String kode) {
        switch (kode) {
            case "N":
                return "Normatif";
            case "C":
                return "Cuti";
            case "I":
                return "Izin";
            default:
                return "-";
        }
    }

    private Color warnaCell(Pegawai pegawai, LocalDate tanggal) {
        List<ImportShift> jadwal = pegawai.jadwalPada(tanggal);
        boolean absen = jadwal.isEmpty();

        if (absen ? luarJadwalTidakLengkap(pegawai, tanggal) : 0 < jumlahScanTidakTerpakai(pegawai, tanggal)) {
            return WARNA_TIDAK_LENGKAP;
        }

        for (ImportShift shift : jadwal) {
            if (!masalahShift(shift).isEmpty() && !tidakLengkapTepi(shift)) {
                return WARNA_TIDAK_LENGKAP;
            }

            if (shift.kosong()) {
                absen = true;
            }
        }

        if (!absen || (jadwal.isEmpty() && pegawai.selesaiPada(tanggal, null))) {
            return null;
        }

        switch (pegawai.keterangan.getOrDefault(tanggal, "")) {
            case "N":
                return WARNA_NORMATIF;
            case "C":
                return new Color(255, 225, 90);
            case "I":
                return WARNA_IZIN;
            default:
                return !jadwal.isEmpty() ? WARNA_TANPA_KETERANGAN
                    : (hariLibur.contains(tanggal) || DayOfWeek.SUNDAY == tanggal.getDayOfWeek()) ? WARNA_LIBUR
                    : new Color(170, 235, 240);
        }
    }

    private void tampilDetail() {
        int baris = tbRekapFinger.getSelectedRow(), kolom = tbRekapFinger.getSelectedColumn();

        if (0 > baris || baris >= listRekap.size() || KOLOM_TANGGAL_AWAL > kolom) {
            return;
        }

        refreshMappingShift();

        detailTersimpan = false;
        bukaDetail(listRekap.get(baris), importAwal.plusDays(kolom - KOLOM_TANGGAL_AWAL), WindowImportScanlogFingerspot);
    }

    private void tampilDetailTersimpan() {
        int baris = tbKehadiran.getSelectedRow(), kolom = tbKehadiran.getSelectedColumn();
        if (0 > baris || 0 > kolom || null == kehadiranAwal || !akses.getrekap_kehadiran_smc()) {
            return;
        }

        int kolomModel = tbKehadiran.convertColumnIndexToModel(kolom);
        if (KOLOM_TANGGAL_AWAL > kolomModel || kolomModel >= tabMode.getColumnCount() - KOLOM_REKAP.length) {
            return;
        }

        LocalDate tanggal = kehadiranAwal.plusDays(kolomModel - KOLOM_TANGGAL_AWAL);
        Pegawai pegawai;

        setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));
        try {
            pegawai = muatPresensiTersimpan(tabMode.getValueAt(tbKehadiran.convertRowIndexToModel(baris), 0).toString(), tanggal);
        } catch (Exception e) {
            System.out.println("Notif : " + e);
            setCursor(Cursor.getDefaultCursor());
            JOptionPane.showMessageDialog(this, "Terjadi kesalahan pada saat memuat presensi..!!", "Gagal", JOptionPane.ERROR_MESSAGE);

            return;
        }
        setCursor(Cursor.getDefaultCursor());

        if (null == pegawai || pegawai.jadwalPada(tanggal).isEmpty()) {
            JOptionPane.showMessageDialog(this, "Tidak ada jadwal pada tanggal " + tanggal.format(FORMAT_TANGGAL) + "..!!");

            return;
        }

        if (pegawai.bebasScanlog) {
            JOptionPane.showMessageDialog(this, "Presensi pegawai bebas scanlog mengikuti jadwal dan diisi melalui import scanlog..!!");

            return;
        }

        detailTersimpan = true;
        bukaDetail(pegawai, tanggal, this);
    }

    private Pegawai cariPegawai(String nik) throws Exception {
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select pegawai.id, pegawai.nik, pegawai.nama, departemen.nama as departemen, stts_kerja.bebas_scanlog from pegawai inner join departemen on departemen.dep_id = pegawai.departemen " +
            "left join stts_kerja on stts_kerja.stts = pegawai.stts_kerja where pegawai.nik = ?"
        )) {
            ps.setString(1, nik);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? new Pegawai(rs.getString("id"), rs.getString("nik"), rs.getString("nama"), rs.getString("departemen"), "Ya".equals(rs.getString("bebas_scanlog"))) : null;
            }
        }
    }

    private Pegawai muatPresensiTersimpan(String nik, LocalDate tanggal) throws Exception {
        Pegawai pegawai = cariPegawai(nik);
        if (null == pegawai) {
            return null;
        }

        pegawai.awalPasang = tanggal.minusDays(1);
        loadJadwal(tanggal.minusDays(2), tanggal.plusDays(1), id -> pegawai.id.equals(id) ? pegawai.jadwal : null);
        pegawai.jadwal.sort(Comparator.comparing(shift -> shift.jadwalMasuk));
        loadIzinCuti(tanggal.minusDays(2), tanggal.plusDays(1), item -> pegawai.nik.equals(item) ? pegawai.keterangan : null);
        muatKeterlambatan();

        try (PreparedStatement ps = koneksi.prepareStatement(
            "select rekap_presensi.jam_datang, rekap_presensi.jam_pulang, rekap_presensi.keterangan from rekap_presensi where rekap_presensi.id = ? and rekap_presensi.jam_datang between ? and ? " +
            "order by rekap_presensi.jam_datang"
        )) {
            ps.setString(1, pegawai.id);
            ps.setString(2, tanggal.minusDays(2) + " 00:00:00");
            ps.setString(3, tanggal.plusDays(2) + " 23:59:59");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LocalDateTime datang = rs.getTimestamp("jam_datang").toLocalDateTime(),
                        pulang = null == rs.getTimestamp("jam_pulang") ? null : rs.getTimestamp("jam_pulang").toLocalDateTime();
                    String keterangan = null == rs.getString("keterangan") ? "" : rs.getString("keterangan");
                    boolean tanpaMasuk = keterangan.contains(KETERANGAN_TANPA_MASUK);

                    if (tanpaMasuk && null == pulang) {
                        continue;
                    }

                    ImportShift shift = cariShiftTersimpan(pegawai, tanpaMasuk ? pulang : datang, tanpaMasuk);
                    if (null != shift && null == shift.keteranganTersimpan) {
                        shift.keteranganTersimpan = keterangan;
                    }

                    if (!tanpaMasuk) {
                        tambahScanTersimpan(pegawai, datang, true, datang, shift);
                    }

                    if (null != pulang) {
                        tambahScanTersimpan(pegawai, pulang, false, datang, shift);
                    }
                }
            }
        }

        pegawai.scan.sort(Comparator.comparing(scan -> scan.waktu));
        attachScan(pegawai);

        return pegawai;
    }

    private ImportShift cariShiftTersimpan(Pegawai pegawai, LocalDateTime waktu, boolean pulang) {
        return pegawai.jadwal.stream()
            .filter(shift -> pulang ? waktu.isAfter(shift.jadwalMasuk) && !waktu.isAfter(shift.windowSetelahPulang()) : !waktu.isBefore(shift.windowSebelumMasuk()) && waktu.isBefore(shift.jadwalPulang))
            .findFirst()
            .orElseGet(() -> {
                List<ImportShift> jadwalHari = pegawai.jadwalPada(waktu.toLocalDate());

                return 1 == jadwalHari.size() ? jadwalHari.get(0) : null;
            });
    }

    private void tambahScanTersimpan(Pegawai pegawai, LocalDateTime waktu, boolean masuk, LocalDateTime kunci, ImportShift shift) {
        ScanFinger scan = new ScanFinger(waktu, MODE_TERSIMPAN, masuk, false);
        scan.kunciRekap = kunci;
        scan.tersimpan = shift;
        pegawai.scan.add(scan);
    }

    private void simpanDetailTersimpan() {
        if (null != tbScanLog.getCellEditor()) {
            tbScanLog.getCellEditor().stopCellEditing();
        }

        List<ImportShift> jadwal = pegawaiDetail.jadwalPada(tanggalDetail);
        for (ImportShift shift : jadwal) {
            if (perluDikoreksi(pegawaiDetail, shift)) {
                String masalah = masalahShift(shift);
                JOptionPane.showMessageDialog(WindowDetailLogPresensi, "Presensi shift " + shift.kodeShift + " masih perlu dikoreksi: " +
                    (bolehTidakLengkap(shift) || masalah.isEmpty() ? "masih ada scan tidak terpakai" : masalah.toLowerCase()) + "..!!");

                return;
            }
        }

        long jumlahTidakLengkap = jadwal.stream().filter(this::tidakLengkap).count();
        if (0 < jumlahTidakLengkap && JOptionPane.YES_OPTION != JOptionPane.showConfirmDialog(WindowDetailLogPresensi,
            "Scan presensi tidak lengkap, presensi akan disimpan dengan tanda" + TANDA_TIDAK_LENGKAP + ".\n\n" +
            "Simpan presensi " + pegawaiDetail.nama + " tanggal " + tanggalDetail.format(FORMAT_TANGGAL) + "?\nPresensi yang sudah tercatat pada jam shift yang sama akan diganti.",
            "Konfirmasi", JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE)) {
            return;
        }

        Set<LocalDateTime> kunci = new LinkedHashSet<>(pegawaiDetail.rekapDihapus);
        for (ScanFinger scan : pegawaiDetail.scan) {
            if (null != scan.kunciRekap && jadwal.contains(scan.tersimpan)) {
                kunci.add(scan.kunciRekap);
            }
        }

        boolean sukses = true;
        String gagalSimpan = "Gagal menyimpan presensi";
        WindowDetailLogPresensi.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));

        try {
            Sequel.AutoComitFalse();

            for (LocalDateTime item : kunci) {
                Sequel.menghapustfSmc("rekap_presensi", "rekap_presensi.id = ? and rekap_presensi.jam_datang = ?", pegawaiDetail.id, item.format(FORMAT_SQL));
            }

            for (ImportShift shift : jadwal) {
                if (!shift.kosong()) {
                    hapusPresensiShift(pegawaiDetail, shift);
                }
            }

            for (ImportShift shift : jadwal) {
                if (!sukses) {
                    break;
                }

                if (!shift.kosong()) {
                    sukses = simpanPresensiShift(pegawaiDetail, shift, SUMBER_MANUAL);

                    if (!sukses) {
                        gagalSimpan = "Gagal menyimpan presensi shift " + shift.kodeShift + ", " + shift.tanggal.format(FORMAT_TANGGAL);
                    }
                }
            }

            if (sukses) {
                Sequel.Commit();
            } else {
                Sequel.RollBack();
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
            sukses = false;
            gagalSimpan = "Terjadi kesalahan pada saat menyimpan presensi";
            Sequel.RollBack();
        } finally {
            Sequel.AutoComitTrue();
        }

        WindowDetailLogPresensi.setCursor(Cursor.getDefaultCursor());

        if (!sukses) {
            JOptionPane.showMessageDialog(WindowDetailLogPresensi, gagalSimpan + ".\nSeluruh perubahan dibatalkan, tidak ada data yang tersimpan..!!", "Peringatan", JOptionPane.WARNING_MESSAGE);

            return;
        }

        detailDiubah = false;
        WindowDetailLogPresensi.dispose();
        tampil();
    }

    private void bukaDetail(Pegawai pegawai, LocalDate tanggal, Component relatif) {
        pegawaiDetail = pegawai;
        tanggalDetail = tanggal;
        detailDiubah = false;
        LPegawaiDetail.setText(pegawaiDetail.nik + " - " + pegawaiDetail.nama + ", " + tanggalDetail.format(FORMAT_TANGGAL));

        isLoading = true;
        JenisDetail.setSelectedIndex(null == pegawaiDetail.jadwalPada(tanggalDetail, TABLE_JADWAL_DINAS) && null != pegawaiDetail.jadwalPada(tanggalDetail, TABLE_JADWAL_TAMBAHAN) ? 1 : 0);
        isLoading = false;

        setWaktuDetail(TglScanDetail, cmbJamScan, cmbMenitScan, tanggalDetail.atStartOfDay());
        cmbJamScan.setSelectedIndex(-1);
        cmbMenitScan.setSelectedIndex(-1);
        cmbModeScan.setSelectedIndex(-1);

        BtnSimpanDetail.setVisible(detailTersimpan);
        BtnResetDetail.setVisible(!detailTersimpan);
        BtnHapusShift.setVisible(!detailTersimpan);

        tampilScanDetail();
        tampilShiftDetail();

        WindowDetailLogPresensi.setSize(570, 480);
        WindowDetailLogPresensi.setLocationRelativeTo(relatif);
        WindowDetailLogPresensi.setVisible(true);
    }

    private List<ScanFinger> scanPadaTanggal(Pegawai pegawai, LocalDate tanggal) {
        List<ImportShift> jadwal = pegawai.jadwalPada(tanggal);
        LocalDateTime dari = tanggal.atStartOfDay(),
            sampai = tanggal.plusDays(1).atStartOfDay();

        for (ImportShift shift : jadwal) {
            dari = shift.windowSebelumMasuk().isBefore(dari) ? shift.windowSebelumMasuk() : dari;

            sampai = shift.windowSetelahPulang().isAfter(sampai) ? shift.windowSetelahPulang() : sampai;
        }

        List<ScanFinger> hasil = new ArrayList<>();
        for (ScanFinger scan : pegawai.scan) {
            if (null == scan.shift ? !scan.waktu.isBefore(dari) && scan.waktu.isBefore(sampai) : jadwal.contains(scan.shift)) {
                hasil.add(scan);
            }
        }

        return hasil;
    }

    private long jumlahScanTidakTerpakai(Pegawai pegawai, LocalDate tanggal) {
        if (pegawai.jadwalPada(tanggal).isEmpty()) {
            return 0;
        }

        return scanPadaTanggal(pegawai, tanggal).stream()
            .filter(scan -> null == scan.shift)
            .count();
    }

    private void tampilScanDetail() {
        scanDetail.clear();
        scanDetail.addAll(scanPadaTanggal(pegawaiDetail, tanggalDetail));

        isLoading = true;

        tabModeScan.setRowCount(0);
        for (ScanFinger scan : scanDetail) {
            tabModeScan.addRow(new Object[] {
                scan.waktu.format(FORMAT_TANGGAL),
                scan.waktu.format(FORMAT_JAM),
                modeMesin(scan),
                teksMode(scan.masuk),
                scan.dipakai
            });
        }

        isLoading = false;
    }

    private String detailTable() {
        return JENIS_JADWAL.equals(JenisDetail.getSelectedItem()) ? TABLE_JADWAL_TAMBAHAN : TABLE_JADWAL_DINAS;
    }

    private void hapusShiftDetail() {
        ImportShift shift = pegawaiDetail.jadwalPada(tanggalDetail, detailTable());

        if (null != shift) {
            pegawaiDetail.hapusJadwal(shift);
            perbaruiJadwalDetail();
        }
    }

    private void perbaruiJadwalDetail() {
        pegawaiDetail.jadwal.sort(Comparator.comparing(item -> item.jadwalMasuk));
        muatUlangDetail();
    }

    private void muatUlangDetail() {
        attachScan(pegawaiDetail);

        tampilScanDetail();
        tampilShiftDetail();
        if (detailTersimpan) {
            detailDiubah = true;

            return;
        }

        updateRow(pegawaiDetail);
        importDikoreksi = true;
        simpanDraft();
    }

    private void pindahScan(boolean sebelumnya) {
        if (null != tbScanLog.getCellEditor()) {
            tbScanLog.getCellEditor().stopCellEditing();
        }

        int baris = tbScanLog.getSelectedRow();
        if (0 > baris) {
            JOptionPane.showMessageDialog(WindowDetailLogPresensi, "Silahkan pilih scan yang akan dipindah..!!");

            return;
        }

        pindahScan(scanDetail.get(tbScanLog.convertRowIndexToModel(baris)), sebelumnya, WindowDetailLogPresensi);
    }

    private void pindahScan(ScanFinger scan, boolean sebelumnya, Component induk) {
        LocalDate tanggalTujuan = scan.waktu.toLocalDate().plusDays(sebelumnya ? -1 : 1);
        Comparator<ImportShift> urutan = Comparator.comparing(shift -> shift.jadwalMasuk);
        ImportShift tujuan = pegawaiDetail.jadwalPada(tanggalTujuan).stream()
            .filter(shift -> sebelumnya || !shift.tanggal.isBefore(importAwal))
            .max(sebelumnya ? urutan : urutan.reversed())
            .orElse(null);

        if (null == tujuan) {
            JOptionPane.showMessageDialog(induk, "Tidak ada jadwal pada " + tanggalTujuan.format(FORMAT_TANGGAL) + "..!!");

            return;
        }

        String waktuScan = scan.waktu.format(FORMAT_TANGGAL) + " " + scan.waktu.format(FORMAT_JAM),
            namaTujuan = "shift " + namaShiftScan(tujuan) + " (" + rentangJam(tujuan.jadwalMasuk, tujuan.jadwalPulang) + ")",
            modeTujuan = sebelumnya ? MODE_PULANG : MODE_MASUK;

        if (Boolean.valueOf(sebelumnya).equals(scan.masuk) && JOptionPane.YES_OPTION != JOptionPane.showConfirmDialog(induk,
            "Scan " + waktuScan + " tercatat sebagai " + teksMode(scan.masuk) + ", sedangkan scan yang dipindah ke " + namaTujuan + "\nhanya dapat menjadi " + modeTujuan +
            ".\n\nUbah menjadi " + modeTujuan + " dan pindahkan?", "Konfirmasi", JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE)) {
            return;
        }

        if (tujuan.tanggal.isBefore(importAwal) && null == tujuan.keteranganTersimpan) {
            boolean terhubung;
            try {
                terhubung = hubungkanPresensiSebelumPeriode(pegawaiDetail, tujuan);
            } catch (Exception e) {
                System.out.println("Notif : " + e);
                terhubung = false;
            }

            if (!terhubung) {
                JOptionPane.showMessageDialog(induk, namaTujuan.substring(0, 1).toUpperCase() + namaTujuan.substring(1) + " berada sebelum periode impor.\n" +
                    "Scan hanya dapat dipindah apabila presensi tersimpan pada shift tersebut hanya berisi satu scan masuk..!!");

                return;
            }
        }

        LocalDateTime lama = sebelumnya ? tujuan.getPulang() : tujuan.getDatang();
        if (null != lama && !lama.equals(scan.waktu) && JOptionPane.YES_OPTION != JOptionPane.showConfirmDialog(induk,
            "Jam " + (sebelumnya ? "pulang" : "datang") + " " + namaTujuan + " sudah terisi " + lama.format(FORMAT_TANGGAL) + " " + lama.format(FORMAT_JAM) + ".\nGanti dengan scan " + waktuScan + "?",
            "Konfirmasi", JOptionPane.YES_NO_OPTION)) {
            return;
        }

        LocalDateTime menit = scan.waktu.truncatedTo(ChronoUnit.MINUTES);
        for (ImportShift shift : pegawaiDetail.jadwal) {
            if (null != shift.datangManual && shift.datangManual.truncatedTo(ChronoUnit.MINUTES).equals(menit)) {
                shift.datangManual = null;
            }

            if (null != shift.pulangManual && shift.pulangManual.truncatedTo(ChronoUnit.MINUTES).equals(menit)) {
                shift.pulangManual = null;
            }
        }

        scan.masuk = !sebelumnya;
        if (sebelumnya) {
            tujuan.pulangManual = scan.waktu;
        } else {
            tujuan.datangManual = scan.waktu;
        }

        muatUlangDetail();
    }

    private boolean hubungkanPresensiSebelumPeriode(Pegawai pegawai, ImportShift shift) throws Exception {
        LocalDateTime datang = null;
        String keterangan = null;
        int jumlah = 0;

        try (PreparedStatement ps = koneksi.prepareStatement(
            "select rekap_presensi.jam_datang, rekap_presensi.jam_pulang, rekap_presensi.keterangan from rekap_presensi where rekap_presensi.id = ? and rekap_presensi.jam_datang >= ? and rekap_presensi.jam_datang < ?"
        )) {
            ps.setString(1, pegawai.id);
            ps.setString(2, shift.windowSebelumMasuk().format(FORMAT_SQL));
            ps.setString(3, shift.jadwalPulang.format(FORMAT_SQL));

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    jumlah++;

                    String isi = null == rs.getString("keterangan") ? "" : rs.getString("keterangan");
                    if (null == rs.getTimestamp("jam_pulang") && !isi.contains(KETERANGAN_TANPA_MASUK)) {
                        datang = rs.getTimestamp("jam_datang").toLocalDateTime();
                        keterangan = isi;
                    }
                }
            }
        }

        if (1 != jumlah || null == datang) {
            return false;
        }

        tambahScanTersimpan(pegawai, datang, true, datang, shift);
        pegawai.scan.sort(Comparator.comparing(scan -> scan.waktu));
        shift.keteranganTersimpan = keterangan;

        return true;
    }

    private boolean lengkapiSebelumPeriode(ImportShift shift) {
        return shift.tanggal.isBefore(importAwal) && null != shift.keteranganTersimpan && null != shift.getDatang() && null != shift.getPulang();
    }

    private void tambahScan() {
        if (0 > cmbJamScan.getSelectedIndex() || 0 > cmbMenitScan.getSelectedIndex() || 0 > cmbModeScan.getSelectedIndex()) {
            JOptionPane.showMessageDialog(WindowDetailLogPresensi, "Silahkan pilih jam, menit, dan mode scan terlebih dahulu..!!");

            return;
        }

        LocalDateTime waktu = waktuDetail(TglScanDetail, cmbJamScan, cmbMenitScan);
        boolean masuk = MODE_MASUK.equals(cmbModeScan.getSelectedItem());

        if (pegawaiDetail.scan.stream().anyMatch(scan -> Boolean.valueOf(masuk).equals(scan.masuk) && scan.waktu.truncatedTo(ChronoUnit.MINUTES).equals(waktu))) {
            JOptionPane.showMessageDialog(WindowDetailLogPresensi, "Scan dengan jam dan mode tersebut sudah ada..!!");

            return;
        }

        pegawaiDetail.scan.add(new ScanFinger(waktu, MODE_TAMBAHAN, masuk, true));
        pegawaiDetail.scan.sort(Comparator.comparing(scan -> scan.waktu));

        cmbJamScan.setSelectedIndex(-1);
        cmbMenitScan.setSelectedIndex(-1);
        cmbModeScan.setSelectedIndex(-1);

        muatUlangDetail();
    }

    private void hapusScan() {
        if (null != tbScanLog.getCellEditor()) {
            tbScanLog.getCellEditor().stopCellEditing();
        }

        int baris = tbScanLog.getSelectedRow();
        if (0 > baris) {
            JOptionPane.showMessageDialog(WindowDetailLogPresensi, "Silahkan pilih scan yang akan dihapus..!!");

            return;
        }

        hapusScan(scanDetail.get(tbScanLog.convertRowIndexToModel(baris)), WindowDetailLogPresensi);
    }

    private void hapusScan(ScanFinger scan, Component induk) {
        String waktuScan = scan.waktu.format(FORMAT_TANGGAL) + " " + scan.waktu.format(FORMAT_JAM);

        if (null != scan.kunciRekap && null != scan.tersimpan && !scan.tersimpan.tanggal.equals(tanggalDetail)) {
            JOptionPane.showMessageDialog(induk, "Scan " + waktuScan + " milik presensi tanggal " + scan.tersimpan.tanggal.format(FORMAT_TANGGAL) + ", hapus melalui tanggal tersebut..!!");

            return;
        }

        if (!scan.tambahan && JOptionPane.YES_OPTION != JOptionPane.showConfirmDialog(induk,
            null != scan.kunciRekap ? "Scan tersimpan " + waktuScan + " akan dihapus dari presensi saat disimpan.\nLanjutkan?"
                : "Scan mesin " + waktuScan + " akan diabaikan sampai scanlog diimport ulang.\nLanjutkan?",
            "Konfirmasi", JOptionPane.YES_NO_OPTION)) {
            return;
        }

        if (null != scan.kunciRekap) {
            pegawaiDetail.rekapDihapus.add(scan.kunciRekap);
        }

        pegawaiDetail.scan.remove(scan);
        muatUlangDetail();
    }

    private void tampilShiftDetail() {
        ImportShift shift = pegawaiDetail.jadwalPada(tanggalDetail, detailTable());
        boolean ada = null != shift;

        boolean selesai = !ada && !detailTersimpan && pegawaiDetail.selesaiPada(tanggalDetail, detailTable());

        KdShiftDetail.setText(ada ? shift.kodeShift : "");
        NmShiftDetail.setText(ada ? shift.namaShift : selesai ? "Presensi sudah disimpan" : "Tidak ada jadwal");
        JamShiftDetail.setText(ada ? rentangJam(shift.jadwalMasuk, shift.jadwalPulang) : "");
        BtnShiftDetail.setEnabled(akses.getjadwal_pegawai_smc() && !detailTersimpan && !selesai);
        BtnHapusShift.setEnabled(ada && akses.getjadwal_pegawai_smc());
        CekDatangDetail.setEnabled(ada);
        CekPulangDetail.setEnabled(ada);
        BtnTerapkan.setEnabled(ada);
        ppPindahHariSebelumnya.setEnabled(!pegawaiDetail.bebasScanlog && !detailTersimpan);
        ppPindahHariBerikutnya.setEnabled(!pegawaiDetail.bebasScanlog && !detailTersimpan);
        BtnTambahScan.setEnabled(!pegawaiDetail.bebasScanlog);
        BtnHapusScan.setEnabled(!pegawaiDetail.bebasScanlog);
        if (!ada) {
            CekDatangDetail.setSelected(false);
            CekPulangDetail.setSelected(false);
            setWaktuDetail(TglDatangDetail, cmbJamDatang, cmbMenitDatang, tanggalDetail.atStartOfDay());
            setWaktuDetail(TglPulangDetail, cmbJamPulang, cmbMenitPulang, tanggalDetail.atStartOfDay());
            aktifkanWaktuDetail();
            setStatusDetail("-");

            return;
        }

        CekDatangDetail.setSelected(null != shift.datangManual);
        CekPulangDetail.setSelected(null != shift.pulangManual);

        setWaktuDetail(TglDatangDetail, cmbJamDatang, cmbMenitDatang, null == shift.getDatang() ? shift.jadwalMasuk : shift.getDatang());
        setWaktuDetail(TglPulangDetail, cmbJamPulang, cmbMenitPulang, null == shift.getPulang() ? shift.jadwalPulang : shift.getPulang());

        aktifkanWaktuDetail();
        String masalah = masalahShift(shift);
        long tidakTerpakai = jumlahScanTidakTerpakai(pegawaiDetail, tanggalDetail);
        setStatusDetail(
            (shift.kosong() ? "Tidak hadir" : !masalah.isEmpty() ? masalah + (!detailTersimpan && tidakLengkapTepi(shift) ? ", disimpan sebagai scan tidak lengkap" : "") : statusShift(shift) + (shift.dikoreksi() ? " (dikoreksi)" : "") + (shift.modeOtomatis ? " (mode scan dikoreksi otomatis)" : "") + (shift.gandaLuarJadwal ? " (ada scan ganda di luar jam shift)" : "")) +
            (0 == tidakTerpakai ? "" : ", " + tidakTerpakai + " scan tidak terpakai, hapus atau pakai scan tersebut")
        );
    }

    private void setStatusDetail(String status) {
        LStatusDetail.setText("<html>" + status.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;") + "</html>");
        LStatusDetail.setToolTipText(status);
    }

    private void setWaktuDetail(widget.Tanggal tanggal, widget.ComboBox jam, widget.ComboBox menit, LocalDateTime waktu) {
        tanggal.setDate(Date.from(waktu.atZone(ZoneId.systemDefault()).toInstant()));
        jam.setSelectedIndex(waktu.getHour());
        menit.setSelectedIndex(waktu.getMinute());
    }

    private void aktifkanWaktuDetail() {
        boolean datang = CekDatangDetail.isEnabled() && CekDatangDetail.isSelected(), pulang = CekPulangDetail.isEnabled() && CekPulangDetail.isSelected();
        TglDatangDetail.setEnabled(datang);
        cmbJamDatang.setEnabled(datang);
        cmbMenitDatang.setEnabled(datang);
        TglPulangDetail.setEnabled(pulang);
        cmbJamPulang.setEnabled(pulang);
        cmbMenitPulang.setEnabled(pulang);
    }

    private LocalDateTime waktuDetail(widget.Tanggal tanggal, widget.ComboBox jam, widget.ComboBox menit) {
        return tanggal.getLocalDate().atTime(jam.getSelectedIndex(), menit.getSelectedIndex());
    }

    private void ubahModeScan(int baris) {
        if (baris >= scanDetail.size()) {
            return;
        }

        scanDetail.get(baris).masuk = modeScan(String.valueOf(tabModeScan.getValueAt(baris, KOLOM_MODE)));
        attachScan(pegawaiDetail);
        refreshDetail();
        ikutiScanTerpilih();
    }

    private void terapkanKoreksi() {
        ImportShift shift = pegawaiDetail.jadwalPada(tanggalDetail, detailTable());
        if (null == shift) {
            return;
        }

        LocalDateTime datang = !CekDatangDetail.isSelected() ? null : waktuScanKoreksi(waktuDetail(TglDatangDetail, cmbJamDatang, cmbMenitDatang));
        LocalDateTime pulang = !CekPulangDetail.isSelected() ? null : waktuScanKoreksi(waktuDetail(TglPulangDetail, cmbJamPulang, cmbMenitPulang));

        shift.datangManual = null;
        shift.pulangManual = null;

        attachScan(pegawaiDetail);
        shift.datangManual = null == datang || datang.equals(shift.datang) ? null : datang;
        shift.pulangManual = null == pulang || pulang.equals(shift.pulang) ? null : pulang;

        attachScan(pegawaiDetail);

        refreshDetail();
    }

    private LocalDateTime waktuScanKoreksi(LocalDateTime waktu) {
        return pegawaiDetail.scan.stream()
            .map(scan -> scan.waktu)
            .filter(item -> item.truncatedTo(ChronoUnit.MINUTES).equals(waktu))
            .findFirst()
            .orElse(waktu);
    }

    private void ikutiScanTerpilih() {
        int baris = tbScanLog.getSelectedRow();
        if (isLoading || 0 > baris || null == pegawaiDetail || null == pegawaiDetail.jadwalPada(tanggalDetail, detailTable())) {
            return;
        }

        ScanFinger scan = scanDetail.get(tbScanLog.convertRowIndexToModel(baris));
        boolean masuk = sebagaiMasuk(scan);
        if (masuk) {
            setWaktuDetail(TglDatangDetail, cmbJamDatang, cmbMenitDatang, scan.waktu);
        } else {
            setWaktuDetail(TglPulangDetail, cmbJamPulang, cmbMenitPulang, scan.waktu);
        }

        if (masuk ? CekDatangDetail.isSelected() : CekPulangDetail.isSelected()) {
            terapkanKoreksi();
        }
    }

    private void refreshDetail() {
        isLoading = true;
        for (int i = 0; i < scanDetail.size(); i++) {
            tabModeScan.setValueAt(scanDetail.get(i).dipakai, i, 4);
        }
        isLoading = false;

        tampilShiftDetail();
        if (detailTersimpan) {
            detailDiubah = true;

            return;
        }

        updateRow(pegawaiDetail);
        importDikoreksi = true;
        simpanDraft();
    }

    private boolean simpanJadwalLegacy(String id, ImportShift shift, String shiftLegacy) {
        String table = TABLE_JADWAL_TAMBAHAN.equals(shift.table) ? "jadwal_tambahan" : "jadwal_pegawai";
        String kolomHari = "h" + shift.tanggal.getDayOfMonth();

        StringBuilder kolom = new StringBuilder("id, tahun, bulan");
        for (int hari = 1; hari <= 31; hari++) {
            kolom.append(", h").append(hari);
        }

        String[] nilai = new String[34];
        Arrays.fill(nilai, "");
        nilai[0] = id;
        nilai[1] = String.valueOf(shift.tanggal.getYear());
        nilai[2] = String.format("%02d", shift.tanggal.getMonthValue());
        nilai[2 + shift.tanggal.getDayOfMonth()] = shiftLegacy;

        return Sequel.executeRawSmc("insert into " + table + " (" + kolom + ") values (" + "?, ".repeat(33) + "?) on duplicate key update " + kolomHari + " = values(" + kolomHari + ")", nilai);
    }

    private int cariRowJudul(Sheet sheet, Map<String, Integer> kolom) {
        int batas = Math.min(sheet.getLastRowNum(), 20);
        for (int nomor = sheet.getFirstRowNum(); nomor <= batas; nomor++) {
            Row baris = sheet.getRow(nomor);
            if (null == baris) {
                continue;
            }

            kolom.clear();

            for (Cell sel : baris) {
                String judul = bacaTeks(sel).toUpperCase().replaceAll("[^A-Z0-9]", "");
                if (!judul.isEmpty() && !kolom.containsKey(judul)) {
                    kolom.put(judul, sel.getColumnIndex());
                }
            }

            if (kolom.keySet().containsAll(List.of("PIN", "TANGGAL", "JAM", "MODE"))) {
                return nomor;
            }
        }

        kolom.clear();

        throw new IllegalArgumentException("Kolom PIN, Tanggal, Jam, dan Mode tidak ditemukan pada " + (batas + 1) + " baris pertama dari " + (sheet.getLastRowNum() + 1) + " baris yang terbaca.\n\n" + contohBaris(sheet, batas));
    }

    private String contohBaris(Sheet sheet, int batas) {
        StringBuilder contoh = new StringBuilder();
        int dibaca = 0;

        for (int nomor = sheet.getFirstRowNum(); nomor <= batas && 3 > dibaca; nomor++) {
            Row baris = sheet.getRow(nomor);
            if (null == baris) {
                continue;
            }

            StringBuilder isi = new StringBuilder();
            for (Cell sel : baris) {
                isi.append(0 == isi.length() ? "" : " | ").append(bacaTeks(sel));
            }

            if (isi.toString().isBlank()) {
                continue;
            }

            contoh.append(0 == contoh.length() ? "" : "\n")
                .append("Baris ").append(nomor + 1).append(" : ")
                .append(120 < isi.length() ? isi.substring(0, 120) + "..." : isi.toString());

            dibaca++;
        }

        return 0 == contoh.length() ? "Berkas tidak berisi data." : contoh.toString();
    }

    private String bacaTeks(Cell cell) {
        if (null == cell) {
            return "";
        }

        if (CellType.NUMERIC == cell.getCellType()) {
            double value = cell.getNumericCellValue();

            return value == Math.floor(value) ? String.valueOf((long) value) : String.valueOf(value);
        }

        if (CellType.STRING == cell.getCellType()) {
            return cell.getStringCellValue().trim();
        }

        return "";
    }

    private LocalDate bacaTanggal(Cell cell) {
        if (null == cell) {
            return null;
        }

        if (CellType.NUMERIC == cell.getCellType()) {
            return cell.getDateCellValue().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
        }

        String value = bacaTeks(cell);

        for (DateTimeFormatter format : FORMAT_TANGGAL_SCANLOG) {
            try {
                return LocalDate.parse(value, format);
            } catch (DateTimeParseException e) {
            }
        }

        return null;
    }

    private LocalTime bacaJam(Cell cell) {
        if (null == cell) {
            return null;
        }

        if (CellType.NUMERIC == cell.getCellType()) {
            double value = cell.getNumericCellValue();

            return LocalTime.ofSecondOfDay(Math.round((value - Math.floor(value)) * 86400) % 86400);
        }

        try {
            return LocalTime.parse(bacaTeks(cell), FORMAT_JAM_SCANLOG);
        } catch (DateTimeParseException e) {
            return null;
        }
    }

    private final class WarnaRekapFinger extends DefaultTableCellRenderer {
        @Override
        public Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected, boolean hasFocus, int row, int column) {
            Component component = super.getTableCellRendererComponent(table, value, isSelected, hasFocus, row, column);

            Color background = (KOLOM_TANGGAL_AWAL <= column && row < listRekap.size())
                ? warnaCell(listRekap.get(row), importAwal.plusDays(column - KOLOM_TANGGAL_AWAL))
                : null;

            if (null == background) {
                background = (1 == row % 2)
                    ? LookAndFeelSMC.ALT_WHITE
                    : Color.WHITE;
            }

            component.setBackground(background);

            boolean gelap = WARNA_TANPA_KETERANGAN.equals(background) || WARNA_IZIN.equals(background) || WARNA_NORMATIF.equals(background);

            component.setForeground(gelap ? Color.WHITE : isSelected ? Color.RED : LookAndFeelSMC.TEXT_DARK);
            component.setFont(component.getFont().deriveFont(isSelected ? Font.BOLD : Font.PLAIN));

            return component;
        }
    }

    private final class WarnaKehadiran extends WarnaTable {
        @Override
        public Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected, boolean hasFocus, int row, int column) {
            Component component = super.getTableCellRendererComponent(table, value, isSelected, hasFocus, row, column);
            if (kolomMinggu.contains(table.convertColumnIndexToModel(column))) {
                component.setBackground(WARNA_LIBUR);
            }
            if (null != value && value.toString().contains(TANDA_TIDAK_LENGKAP)) {
                component.setBackground(WARNA_TIDAK_LENGKAP);
            }
            return component;
        }
    }

    private final class WarnaLogPresensi extends WarnaTable {
        @Override
        public Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected, boolean hasFocus, int row, int column) {
            Component component = super.getTableCellRendererComponent(table, value, isSelected, hasFocus, row, column);
            if (JAM_KOSONG.equals(table.getModel().getValueAt(table.convertRowIndexToModel(row), KOLOM_LOG_JAM))) {
                component.setBackground(WARNA_TIDAK_LENGKAP);
            }
            return component;
        }
    }

    private interface PenerimaScanlog {
        void terima(String pin, LocalDateTime waktu, String mode);
    }

    private static final class PresensiTersimpan {
        private final LocalDateTime datang;
        private final boolean tidakLengkap;

        private PresensiTersimpan(LocalDateTime datang, boolean tidakLengkap) {
            this.datang = datang;
            this.tidakLengkap = tidakLengkap;
        }
    }

    private static final class ScanFinger {
        private final LocalDateTime waktu;
        private final String modeMesin;
        private final boolean tambahan;
        private Boolean masuk;
        private String dipakai = "";
        private ImportShift shift, tersimpan;
        private LocalDateTime kunciRekap;

        private ScanFinger(LocalDateTime waktu, String modeMesin) {
            this(waktu, modeMesin, modeScan(modeMesin), false);
        }

        private ScanFinger(LocalDateTime waktu, String modeMesin, Boolean masuk, boolean tambahan) {
            this.waktu = waktu;
            this.modeMesin = modeMesin;
            this.masuk = masuk;
            this.tambahan = tambahan;
        }
    }

    private static final class ScanImpor {
        private final Pegawai pegawai;
        private final ScanFinger scan;
        private final String kodeShift;

        private ScanImpor(Pegawai pegawai, ScanFinger scan, String kodeShift) {
            this.pegawai = pegawai;
            this.scan = scan;
            this.kodeShift = kodeShift;
        }
    }

    private static final class MasterShift {
        private final String kodeShift, namaShift, shift;
        private final LocalTime jamMasuk, jamPulang;

        private MasterShift(String kodeShift, String namaShift, String shift, LocalTime jamMasuk, LocalTime jamPulang) {
            this.kodeShift = kodeShift;
            this.namaShift = namaShift;
            this.shift = shift;
            this.jamMasuk = jamMasuk;
            this.jamPulang = jamPulang;
        }
    }

    private static final class ImportShift {
        private final LocalDate tanggal;
        private final String table;
        private String kodeAsal, kodeShift, namaShift, shift;
        private LocalDateTime jadwalMasuk, jadwalPulang;
        private LocalDateTime datang, pulang, datangManual, pulangManual;
        private ScanFinger scanDatang, scanPulang;
        private boolean gandaLuarJadwal, modeOtomatis;
        private String keteranganTersimpan;

        private ImportShift(LocalDate tanggal, String table, String kodeAsal, MasterShift master) {
            this.tanggal = tanggal;
            this.table = table;
            this.kodeAsal = kodeAsal;

            pakai(master);
        }

        private void pakai(MasterShift master) {
            kodeShift = master.kodeShift;
            namaShift = master.namaShift;
            shift = master.shift;
            jadwalMasuk = tanggal.atTime(master.jamMasuk);

            jadwalPulang = master.jamPulang.isAfter(master.jamMasuk)
                ? tanggal.atTime(master.jamPulang)
                : tanggal.plusDays(1).atTime(master.jamPulang);
        }

        private LocalDateTime getDatang() {
            return null == datangManual ? datang : datangManual;
        }

        private LocalDateTime getPulang() {
            return null == pulangManual ? pulang : pulangManual;
        }

        private LocalDateTime getJamDatang() {
            return null == getDatang() ? jadwalMasuk : getDatang();
        }

        private boolean kosong() {
            return null == getDatang() && null == getPulang();
        }

        private boolean dikoreksi() {
            return null != datangManual || null != pulangManual || (null != scanDatang && scanDatang.tambahan) || (null != scanPulang && scanPulang.tambahan);
        }

        private LocalDateTime windowSebelumMasuk() {
            return jadwalMasuk.minusHours(3);
        }

        private LocalDateTime windowSetelahPulang() {
            LocalDateTime batas = jadwalPulang.plusHours(4);

            return null != getDatang() && getDatang().isAfter(jadwalMasuk)
                ? batas.plus(Duration.between(jadwalMasuk, getDatang()))
                : batas;
        }

        private boolean dalamWindow(LocalDateTime waktu, boolean datang) {
            return datang ? !waktu.isBefore(windowSebelumMasuk()) && waktu.isBefore(jadwalPulang) : !waktu.isAfter(windowSetelahPulang());
        }
    }

    private static final class Pegawai {
        private final String id, nik, nama, departemen;
        private final List<ScanFinger> scan = new ArrayList<>();
        private final List<ImportShift> jadwal = new ArrayList<>();
        private final List<ImportShift> jadwalDihapus = new ArrayList<>();
        private final List<ImportShift> selesai = new ArrayList<>();
        private final Set<LocalDateTime> scanSelesai = new HashSet<>();
        private final Map<LocalDate, String> keterangan = new HashMap<>();
        private final List<LocalDateTime> rekapDihapus = new ArrayList<>();
        private final boolean bebasScanlog;
        private LocalDate awalPasang;

        private Pegawai(String id, String nik, String nama, String departemen, boolean bebasScanlog) {
            this.id = id;
            this.nik = nik;
            this.nama = nama;
            this.departemen = departemen;
            this.bebasScanlog = bebasScanlog;
        }

        private List<ImportShift> jadwalPada(LocalDate tanggal) {
            return jadwal.stream()
                .filter(shift -> shift.tanggal.equals(tanggal))
                .collect(Collectors.toList());
        }

        private boolean selesaiPada(LocalDate tanggal, String table) {
            return selesai.stream().anyMatch(shift -> shift.tanggal.equals(tanggal) && (null == table || shift.table.equals(table)));
        }

        private ImportShift jadwalPada(LocalDate tanggal, String table) {
            return jadwal.stream()
                .filter(shift -> shift.tanggal.equals(tanggal) && shift.table.equals(table))
                .findFirst()
                .orElse(null);
        }

        private void hapusJadwal(ImportShift shift) {
            jadwal.remove(shift);

            if (null != shift.kodeAsal) {
                jadwalDihapus.add(shift);
            }
        }

        private void tambahJadwal(LocalDate tanggal, String table, MasterShift master) {
            ImportShift shift = jadwalDihapus.stream()
                .filter(item -> item.tanggal.equals(tanggal) && item.table.equals(table))
                .findFirst()
                .orElse(null);

            if (null == shift) {
                jadwal.add(new ImportShift(tanggal, table, null, master));

                return;
            }

            jadwalDihapus.remove(shift);
            shift.pakai(master);
            jadwal.add(shift);
        }
    }
}
