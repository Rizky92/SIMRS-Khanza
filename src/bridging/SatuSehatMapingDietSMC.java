package bridging;

import fungsi.WarnaTable;
import fungsi.akses;
import fungsi.batasInput;
import fungsi.koneksiDB;
import fungsi.sekuel;
import fungsi.validasi;
import java.awt.Cursor;
import java.awt.Dimension;
import java.awt.event.KeyAdapter;
import java.awt.event.KeyEvent;
import java.awt.event.WindowAdapter;
import java.awt.event.WindowEvent;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import javax.swing.DefaultComboBoxModel;
import javax.swing.JOptionPane;
import javax.swing.JTable;
import javax.swing.SwingUtilities;
import javax.swing.event.DocumentEvent;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableColumn;

public final class SatuSehatMapingDietSMC extends javax.swing.JDialog {
    private static final String CLINICAL_TERM = "http://terminology.kemkes.go.id/CodeSystem/clinical-term", SNOMED = "http://snomed.info/sct";
    private static final String[][] JENIS = {
        {CLINICAL_TERM, "OV000370", "Diet Diabetes Melitus (DM)", "Diet Diabetes Melitus (DM)"},
        {SNOMED, "386619000", "Low salt diet", "Diet Rendah Garam (RG)"},
        {CLINICAL_TERM, "OV000371", "Diet Diabetes Melitus (DM) Rendah Garam (RG)", "Diet Diabetes Melitus (DM) Rendah Garam (RG)"},
        {SNOMED, "1055207008", "Decreased fat and oil diet", "Diet Rendah Lemak (RL)"},
        {SNOMED, "1055200005", "Increased protein and/or protein derivative diet", "Diet Tinggi Energi Tinggi Protein (TETP)"},
        {CLINICAL_TERM, "OV000372", "Diet Hati (DH)", "Diet Hati (DH)"},
        {CLINICAL_TERM, "OV000373", "Diet lambung (DL)", "Diet Lambung (DL)"},
        {CLINICAL_TERM, "OV000374", "Diet Rendah Protein (RP/protein 20 - 40 g)", "Diet Rendah Protein (RP/protein 20 - 40 g)"},
        {CLINICAL_TERM, "OV000375", "Diet Rendah Protein (RP/protein 50 g)", "Diet Rendah Protein (RP/protein 50 g)"},
        {CLINICAL_TERM, "OV000376", "Diet Rendah Protein (RP/protein 60 g)", "Diet Rendah Protein (RP/protein 60 g)"},
        {CLINICAL_TERM, "OV000377", "Diet Diabetes Melitus Rendah Protein (DMRP/protein 20 - 40 g)", "Diet Diabetes Melitus Rendah Protein (DMRP/protein 20 - 40 g)"},
        {CLINICAL_TERM, "OV000378", "Diet Diabetes Melitus Rendah Protein (DMRP/protein 50 g)", "Diet Diabetes Melitus Rendah Protein (DMRP/protein 50 g)"},
        {CLINICAL_TERM, "OV000379", "Diet Diabetes Melitus Rendah Protein (DMRP/protein 60 g)", "Diet Diabetes Melitus Rendah Protein (DMRP/protein 60 g)"},
        {CLINICAL_TERM, "OV000380", "Diet Jantung", "Diet Jantung"},
        {SNOMED, "437321000124104", "Decreased iodine diet", "Diet Rendah Iodium"},
        {SNOMED, "278904002", "Hemodialysis diet", "Diet Hemodialisis"},
        {CLINICAL_TERM, "OV000382", "Diet Hemodialisis Diabetes Melitus", "Diet Hemodialisis Diabetes Melitus"},
        {CLINICAL_TERM, "OV000383", "Diet Hemodialisis Rendah Garam", "Diet Hemodialisis Rendah Garam"},
        {SNOMED, "22745007", "Low purine diet", "Diet Rendah Purin"},
        {SNOMED, "160675002", "Low residue diet", "Diet Rendah Sisa"},
        {CLINICAL_TERM, "OV000385", "Diet Hiperemesis", "Diet Hiperemesis"},
        {CLINICAL_TERM, "OV000386", "Diet Preeklamsia", "Diet Preeklamsia"},
        {CLINICAL_TERM, "OV000387", "Diet Tes pemeriksaan", "Diet Tes Pemeriksaan"},
        {SNOMED, "765021002", "Vegetarian diet", "Diet Vegetarian"}
    };
    private static final String[][] BENTUK = {
        {SNOMED, "228055009", "Liquidized food", "Makanan Cair"},
        {CLINICAL_TERM, "OV000368", "Makanan blenderized", "Makanan Blenderized"},
        {SNOMED, "441791000124106", "Strained food", "Makanan Saring"},
        {SNOMED, "228059003", "Soft food", "Makanan Lunak"},
        {SNOMED, "228060008", "Solid food", "Makanan Biasa"}
    };
    private static final String ECL_JENIS = "ecl/<<384760004 |Feeding and dietary regime|";
    private final List<String[]> pilihanJenis = new ArrayList<>(Arrays.asList(JENIS)), pilihanBentuk = new ArrayList<>(Arrays.asList(BENTUK));
    private final DefaultComboBoxModel<String> modelJenis = new DefaultComboBoxModel<>(pilihan(pilihanJenis)), modelBentuk = new DefaultComboBoxModel<>(pilihan(pilihanBentuk));
    private final DefaultTableModel tabMode;
    private final sekuel Sequel = new sekuel();
    private final validasi Valid = new validasi();
    private final Connection koneksi = koneksiDB.condb();
    private final ExecutorService executor = Executors.newSingleThreadExecutor();
    private volatile boolean ceksukses = false;

    public SatuSehatMapingDietSMC(java.awt.Frame parent, boolean modal) {
        super(parent, modal);
        initComponents();

        this.setLocation(8, 1);
        setSize(628, 674);

        tabMode = new DefaultTableModel(null, new Object[] {
            "Kode Diet", "Nama Diet", "Jenis Diet Code", "Jenis Diet System", "Jenis Diet Display", "Bentuk Makanan Code", "Bentuk Makanan System", "Bentuk Makanan Display"
        }) {
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex) {
                return false;
            }
        };
        tbDiet.setModel(tabMode);

        tbDiet.setPreferredScrollableViewportSize(new Dimension(500, 500));
        tbDiet.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);

        int[] lebar = {65, 200, 110, 230, 250, 130, 230, 150};
        for (int i = 0; i < lebar.length; i++) {
            TableColumn column = tbDiet.getColumnModel().getColumn(i);
            column.setPreferredWidth(lebar[i]);
        }
        tbDiet.setDefaultRenderer(Object.class, new WarnaTable());

        CmbJenis.setModel(modelJenis);
        CmbBentuk.setModel(modelBentuk);

        TCari.setDocument(new batasInput((byte) 100).getKata(TCari));

        ChkInput.setSelected(false);
        isForm();
    }

    @SuppressWarnings("unchecked")
    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {

        internalFrame1 = new widget.InternalFrame();
        Scroll = new widget.ScrollPane();
        tbDiet = new widget.Table();
        jPanel3 = new javax.swing.JPanel();
        panelGlass8 = new widget.panelisi();
        BtnSimpan = new widget.Button();
        BtnBatal = new widget.Button();
        BtnHapus = new widget.Button();
        BtnEdit = new widget.Button();
        BtnAll = new widget.Button();
        BtnKeluar = new widget.Button();
        panelGlass9 = new widget.panelisi();
        jLabel6 = new widget.Label();
        TCari = new widget.TextBox();
        BtnCari = new widget.Button();
        jLabel7 = new widget.Label();
        LCount = new widget.Label();
        PanelInput = new javax.swing.JPanel();
        ChkInput = new widget.CekBox();
        FormInput = new widget.PanelBiasa();
        jLabel4 = new widget.Label();
        KdDiet = new widget.TextBox();
        NmDiet = new widget.TextBox();
        jLabel5 = new widget.Label();
        CmbJenis = new widget.ComboBox();
        BtnCariSnomedJenis = new widget.Button();
        jLabel8 = new widget.Label();
        CmbBentuk = new widget.ComboBox();

        setDefaultCloseOperation(javax.swing.WindowConstants.DISPOSE_ON_CLOSE);
        setUndecorated(true);
        setResizable(false);
        addWindowListener(new java.awt.event.WindowAdapter() {
            public void windowOpened(java.awt.event.WindowEvent evt) {
                formWindowOpened(evt);
            }
        });

        internalFrame1.setBorder(javax.swing.BorderFactory.createTitledBorder(javax.swing.BorderFactory.createLineBorder(new java.awt.Color(240, 245, 235)), "::[ Mapping Diet Satu Sehat ]::", javax.swing.border.TitledBorder.DEFAULT_JUSTIFICATION, javax.swing.border.TitledBorder.DEFAULT_POSITION, new java.awt.Font("Tahoma", 0, 11), new java.awt.Color(50, 50, 50))); // NOI18N
        internalFrame1.setName("internalFrame1"); // NOI18N
        internalFrame1.setLayout(new java.awt.BorderLayout(1, 1));

        Scroll.setName("Scroll"); // NOI18N
        Scroll.setOpaque(true);

        tbDiet.setToolTipText("Silahkan klik untuk memilih data yang mau diedit ataupun dihapus");
        tbDiet.setName("tbDiet"); // NOI18N
        tbDiet.addMouseListener(new java.awt.event.MouseAdapter() {
            public void mouseClicked(java.awt.event.MouseEvent evt) {
                tbDietMouseClicked(evt);
            }
        });
        tbDiet.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyReleased(java.awt.event.KeyEvent evt) {
                tbDietKeyReleased(evt);
            }
        });
        Scroll.setViewportView(tbDiet);

        internalFrame1.add(Scroll, java.awt.BorderLayout.CENTER);

        jPanel3.setName("jPanel3"); // NOI18N
        jPanel3.setOpaque(false);
        jPanel3.setPreferredSize(new java.awt.Dimension(44, 100));
        jPanel3.setLayout(new java.awt.BorderLayout(1, 1));

        panelGlass8.setName("panelGlass8"); // NOI18N
        panelGlass8.setPreferredSize(new java.awt.Dimension(44, 44));
        panelGlass8.setLayout(new java.awt.FlowLayout(java.awt.FlowLayout.LEFT, 5, 9));

        BtnSimpan.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/save-16x16.png"))); // NOI18N
        BtnSimpan.setMnemonic('S');
        BtnSimpan.setText("Simpan");
        BtnSimpan.setToolTipText("Alt+S");
        BtnSimpan.setName("BtnSimpan"); // NOI18N
        BtnSimpan.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnSimpan.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnSimpanActionPerformed(evt);
            }
        });
        BtnSimpan.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnSimpanKeyPressed(evt);
            }
        });
        panelGlass8.add(BtnSimpan);

        BtnBatal.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/Cancel-2-16x16.png"))); // NOI18N
        BtnBatal.setMnemonic('B');
        BtnBatal.setText("Baru");
        BtnBatal.setToolTipText("Alt+B");
        BtnBatal.setName("BtnBatal"); // NOI18N
        BtnBatal.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnBatal.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnBatalActionPerformed(evt);
            }
        });
        BtnBatal.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnBatalKeyPressed(evt);
            }
        });
        panelGlass8.add(BtnBatal);

        BtnHapus.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/stop_f2.png"))); // NOI18N
        BtnHapus.setMnemonic('H');
        BtnHapus.setText("Hapus");
        BtnHapus.setToolTipText("Alt+H");
        BtnHapus.setName("BtnHapus"); // NOI18N
        BtnHapus.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnHapus.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnHapusActionPerformed(evt);
            }
        });
        BtnHapus.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnHapusKeyPressed(evt);
            }
        });
        panelGlass8.add(BtnHapus);

        BtnEdit.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/inventaris.png"))); // NOI18N
        BtnEdit.setMnemonic('G');
        BtnEdit.setText("Ganti");
        BtnEdit.setToolTipText("Alt+G");
        BtnEdit.setName("BtnEdit"); // NOI18N
        BtnEdit.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnEdit.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnEditActionPerformed(evt);
            }
        });
        BtnEdit.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnEditKeyPressed(evt);
            }
        });
        panelGlass8.add(BtnEdit);

        BtnAll.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/Search-16x16.png"))); // NOI18N
        BtnAll.setMnemonic('M');
        BtnAll.setText("Semua");
        BtnAll.setToolTipText("Alt+M");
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
        panelGlass8.add(BtnAll);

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
        panelGlass8.add(BtnKeluar);

        jPanel3.add(panelGlass8, java.awt.BorderLayout.CENTER);

        panelGlass9.setName("panelGlass9"); // NOI18N
        panelGlass9.setPreferredSize(new java.awt.Dimension(44, 44));
        panelGlass9.setLayout(new java.awt.FlowLayout(java.awt.FlowLayout.LEFT, 5, 9));

        jLabel6.setText("Key Word :");
        jLabel6.setName("jLabel6"); // NOI18N
        jLabel6.setPreferredSize(new java.awt.Dimension(70, 23));
        panelGlass9.add(jLabel6);

        TCari.setName("TCari"); // NOI18N
        TCari.setPreferredSize(new java.awt.Dimension(450, 23));
        TCari.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                TCariKeyPressed(evt);
            }
        });
        panelGlass9.add(TCari);

        BtnCari.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/accept.png"))); // NOI18N
        BtnCari.setMnemonic('2');
        BtnCari.setToolTipText("Alt+2");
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
        panelGlass9.add(BtnCari);

        jLabel7.setText("Record :");
        jLabel7.setName("jLabel7"); // NOI18N
        jLabel7.setPreferredSize(new java.awt.Dimension(75, 23));
        panelGlass9.add(jLabel7);

        LCount.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        LCount.setText("0");
        LCount.setName("LCount"); // NOI18N
        LCount.setPreferredSize(new java.awt.Dimension(80, 23));
        panelGlass9.add(LCount);

        jPanel3.add(panelGlass9, java.awt.BorderLayout.PAGE_START);

        internalFrame1.add(jPanel3, java.awt.BorderLayout.PAGE_END);

        PanelInput.setName("PanelInput"); // NOI18N
        PanelInput.setOpaque(false);
        PanelInput.setPreferredSize(new java.awt.Dimension(660, 125));
        PanelInput.setLayout(new java.awt.BorderLayout(1, 1));

        ChkInput.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/143.png"))); // NOI18N
        ChkInput.setMnemonic('I');
        ChkInput.setText(".: Input Data");
        ChkInput.setToolTipText("Alt+I");
        ChkInput.setBorderPainted(true);
        ChkInput.setBorderPaintedFlat(true);
        ChkInput.setFocusable(false);
        ChkInput.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        ChkInput.setHorizontalTextPosition(javax.swing.SwingConstants.RIGHT);
        ChkInput.setName("ChkInput"); // NOI18N
        ChkInput.setPreferredSize(new java.awt.Dimension(192, 20));
        ChkInput.setRolloverIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/143.png"))); // NOI18N
        ChkInput.setRolloverSelectedIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/145.png"))); // NOI18N
        ChkInput.setSelectedIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/145.png"))); // NOI18N
        ChkInput.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ChkInputActionPerformed(evt);
            }
        });
        PanelInput.add(ChkInput, java.awt.BorderLayout.PAGE_END);

        FormInput.setName("FormInput"); // NOI18N
        FormInput.setPreferredSize(new java.awt.Dimension(100, 104));
        FormInput.setLayout(null);

        jLabel4.setText("Diet :");
        jLabel4.setName("jLabel4"); // NOI18N
        FormInput.add(jLabel4);
        jLabel4.setBounds(0, 10, 110, 23);

        KdDiet.setEditable(false);
        KdDiet.setName("KdDiet"); // NOI18N
        FormInput.add(KdDiet);
        KdDiet.setBounds(114, 10, 60, 23);

        NmDiet.setEditable(false);
        NmDiet.setName("NmDiet"); // NOI18N
        FormInput.add(NmDiet);
        NmDiet.setBounds(177, 10, 250, 23);

        jLabel5.setText("Jenis Diet :");
        jLabel5.setName("jLabel5"); // NOI18N
        FormInput.add(jLabel5);
        jLabel5.setBounds(0, 40, 110, 23);

        CmbJenis.setName("CmbJenis"); // NOI18N
        CmbJenis.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                CmbJenisKeyPressed(evt);
            }
        });
        FormInput.add(CmbJenis);
        CmbJenis.setBounds(114, 40, 480, 23);

        BtnCariSnomedJenis.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/190.png"))); // NOI18N
        BtnCariSnomedJenis.setMnemonic('1');
        BtnCariSnomedJenis.setToolTipText("Cari jenis diet lain di SNOMED CT (Alt+1)");
        BtnCariSnomedJenis.setName("BtnCariSnomedJenis"); // NOI18N
        BtnCariSnomedJenis.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnCariSnomedJenisActionPerformed(evt);
            }
        });
        BtnCariSnomedJenis.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnCariSnomedJenisKeyPressed(evt);
            }
        });
        FormInput.add(BtnCariSnomedJenis);
        BtnCariSnomedJenis.setBounds(597, 40, 28, 23);

        jLabel8.setText("Bentuk Makanan :");
        jLabel8.setName("jLabel8"); // NOI18N
        FormInput.add(jLabel8);
        jLabel8.setBounds(0, 70, 110, 23);

        CmbBentuk.setName("CmbBentuk"); // NOI18N
        CmbBentuk.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                CmbBentukKeyPressed(evt);
            }
        });
        FormInput.add(CmbBentuk);
        CmbBentuk.setBounds(114, 70, 250, 23);

        PanelInput.add(FormInput, java.awt.BorderLayout.CENTER);

        internalFrame1.add(PanelInput, java.awt.BorderLayout.PAGE_START);

        getContentPane().add(internalFrame1, java.awt.BorderLayout.CENTER);

        pack();
    }// </editor-fold>//GEN-END:initComponents

    private void tbDietMouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tbDietMouseClicked
        if (tabMode.getRowCount() != 0) {
            getData();
        }
    }//GEN-LAST:event_tbDietMouseClicked

    private void tbDietKeyReleased(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_tbDietKeyReleased
        if (tabMode.getRowCount() != 0 && (KeyEvent.VK_ENTER == evt.getKeyCode() || KeyEvent.VK_UP == evt.getKeyCode() || KeyEvent.VK_DOWN == evt.getKeyCode())) {
            getData();
        }
    }//GEN-LAST:event_tbDietKeyReleased

    private void BtnSimpanActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnSimpanActionPerformed
        if (isValidInput() && Sequel.menyimpantfNotifSmc("mapping diet", "satu_sehat_mapping_diet_smc",
            "kd_diet, jenis_code, jenis_system, jenis_display, bentuk_code, bentuk_system, bentuk_display", nilaiMapping(KdDiet.getText()))) {
            emptTeks();
            runBackground(this::tampil);
        }
    }//GEN-LAST:event_BtnSimpanActionPerformed

    private void BtnSimpanKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnSimpanKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnSimpanActionPerformed(null);
        } else {
            Valid.pindah(evt, CmbBentuk, BtnBatal);
        }
    }//GEN-LAST:event_BtnSimpanKeyPressed

    private void BtnBatalActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnBatalActionPerformed
        emptTeks();
    }//GEN-LAST:event_BtnBatalActionPerformed

    private void BtnBatalKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnBatalKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            emptTeks();
        } else {
            Valid.pindah(evt, BtnSimpan, BtnHapus);
        }
    }//GEN-LAST:event_BtnBatalKeyPressed

    private void BtnHapusActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnHapusActionPerformed
        if (KdDiet.getText().isBlank()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih diet yang mappingnya mau dihapus..!!");
            tbDiet.requestFocus();
        } else if (Sequel.menghapustfSmc("satu_sehat_mapping_diet_smc", "kd_diet = ?", KdDiet.getText())) {
            emptTeks();
            runBackground(this::tampil);
        } else {
            JOptionPane.showMessageDialog(rootPane, "Diet " + NmDiet.getText() + " belum dimapping..!!");
        }
    }//GEN-LAST:event_BtnHapusActionPerformed

    private void BtnHapusKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnHapusKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnHapusActionPerformed(null);
        } else {
            Valid.pindah(evt, BtnBatal, BtnEdit);
        }
    }//GEN-LAST:event_BtnHapusKeyPressed

    private void BtnEditActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnEditActionPerformed
        if (!isValidInput()) {
            return;
        }
        String[] nilai = nilaiMapping(null);
        if (Sequel.mengupdatetfSmc("satu_sehat_mapping_diet_smc", "jenis_code = ?, jenis_system = ?, jenis_display = ?, bentuk_code = ?, bentuk_system = ?, bentuk_display = ?",
            "kd_diet = ?", nilai[1], nilai[2], nilai[3], nilai[4], nilai[5], nilai[6], KdDiet.getText())) {
            emptTeks();
            runBackground(this::tampil);
        } else {
            JOptionPane.showMessageDialog(rootPane, "Diet " + NmDiet.getText() + " belum dimapping, silahkan simpan terlebih dahulu..!!");
        }
    }//GEN-LAST:event_BtnEditActionPerformed

    private void BtnEditKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnEditKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnEditActionPerformed(null);
        } else {
            Valid.pindah(evt, BtnHapus, BtnAll);
        }
    }//GEN-LAST:event_BtnEditKeyPressed

    private void BtnAllActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnAllActionPerformed
        TCari.setText("");
        runBackground(this::tampil);
    }//GEN-LAST:event_BtnAllActionPerformed

    private void BtnAllKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnAllKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnAllActionPerformed(null);
        } else {
            Valid.pindah(evt, BtnEdit, BtnKeluar);
        }
    }//GEN-LAST:event_BtnAllKeyPressed

    private void BtnKeluarActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnKeluarActionPerformed
        dispose();
    }//GEN-LAST:event_BtnKeluarActionPerformed

    private void BtnKeluarKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnKeluarKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            dispose();
        } else {
            Valid.pindah(evt, BtnAll, TCari);
        }
    }//GEN-LAST:event_BtnKeluarKeyPressed

    private void TCariKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_TCariKeyPressed
        if (KeyEvent.VK_ENTER == evt.getKeyCode() || KeyEvent.VK_PAGE_DOWN == evt.getKeyCode()) {
            BtnCariActionPerformed(null);
        } else if (KeyEvent.VK_PAGE_UP == evt.getKeyCode()) {
            BtnKeluar.requestFocus();
        } else if (KeyEvent.VK_UP == evt.getKeyCode()) {
            tbDiet.requestFocus();
        }
    }//GEN-LAST:event_TCariKeyPressed

    private void BtnCariActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariActionPerformed
        runBackground(this::tampil);
    }//GEN-LAST:event_BtnCariActionPerformed

    private void BtnCariKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnCariActionPerformed(null);
        } else {
            Valid.pindah(evt, TCari, BtnAll);
        }
    }//GEN-LAST:event_BtnCariKeyPressed

    private void ChkInputActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ChkInputActionPerformed
        isForm();
    }//GEN-LAST:event_ChkInputActionPerformed

    private void CmbJenisKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_CmbJenisKeyPressed
        Valid.pindah(evt, TCari, BtnCariSnomedJenis);
    }//GEN-LAST:event_CmbJenisKeyPressed

    private void CmbBentukKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_CmbBentukKeyPressed
        Valid.pindah(evt, BtnCariSnomedJenis, BtnSimpan);
    }//GEN-LAST:event_CmbBentukKeyPressed

    private void BtnCariSnomedJenisActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariSnomedJenisActionPerformed
        DlgPencarianSnomedSMC snomed = new DlgPencarianSnomedSMC(null, false);
        snomed.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosed(WindowEvent e) {
                JTable tabel = snomed.getTable();
                if (-1 != tabel.getSelectedRow()) {
                    CmbJenis.setSelectedIndex(pilih(pilihanJenis, modelJenis, tabel.getValueAt(tabel.getSelectedRow(), 0).toString(),
                        tabel.getValueAt(tabel.getSelectedRow(), 1).toString(), tabel.getValueAt(tabel.getSelectedRow(), 2).toString()));
                }
                BtnCariSnomedJenis.requestFocus();
            }
        });
        snomed.getTable().addKeyListener(new KeyAdapter() {
            @Override
            public void keyPressed(KeyEvent e) {
                if (KeyEvent.VK_SPACE == e.getKeyCode()) {
                    snomed.dispose();
                }
            }
        });
        snomed.setSize(internalFrame1.getWidth() - 20, internalFrame1.getHeight() - 20);
        snomed.setLocationRelativeTo(internalFrame1);
        snomed.emptTeks();
        snomed.setParameter(ECL_JENIS);
        snomed.setVisible(true);
    }//GEN-LAST:event_BtnCariSnomedJenisActionPerformed

    private void BtnCariSnomedJenisKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariSnomedJenisKeyPressed
        if (KeyEvent.VK_ENTER == evt.getKeyCode()) {
            BtnCariSnomedJenisActionPerformed(null);
        } else {
            Valid.pindah(evt, CmbJenis, CmbBentuk);
        }
    }//GEN-LAST:event_BtnCariSnomedJenisKeyPressed

    private void formWindowOpened(java.awt.event.WindowEvent evt) {//GEN-FIRST:event_formWindowOpened
        runBackground(this::tampil);
        if ("aktif".equals(koneksiDB.CARICEPAT())) {
            TCari.getDocument().addDocumentListener(new javax.swing.event.DocumentListener() {
                @Override
                public void insertUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        runBackground(SatuSehatMapingDietSMC.this::tampil);
                    }
                }

                @Override
                public void removeUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        runBackground(SatuSehatMapingDietSMC.this::tampil);
                    }
                }

                @Override
                public void changedUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        runBackground(SatuSehatMapingDietSMC.this::tampil);
                    }
                }
            });
        }
    }//GEN-LAST:event_formWindowOpened

    public static void main(String args[]) {
        java.awt.EventQueue.invokeLater(() -> {
            SatuSehatMapingDietSMC dialog = new SatuSehatMapingDietSMC(new javax.swing.JFrame(), true);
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
    private widget.Button BtnAll;
    private widget.Button BtnBatal;
    private widget.Button BtnCari;
    private widget.Button BtnCariSnomedJenis;
    private widget.Button BtnEdit;
    private widget.Button BtnHapus;
    private widget.Button BtnKeluar;
    private widget.Button BtnSimpan;
    private widget.CekBox ChkInput;
    private widget.ComboBox CmbBentuk;
    private widget.ComboBox CmbJenis;
    private widget.PanelBiasa FormInput;
    private widget.TextBox KdDiet;
    private widget.Label LCount;
    private widget.TextBox NmDiet;
    private javax.swing.JPanel PanelInput;
    private widget.ScrollPane Scroll;
    private widget.TextBox TCari;
    private widget.InternalFrame internalFrame1;
    private widget.Label jLabel4;
    private widget.Label jLabel5;
    private widget.Label jLabel6;
    private widget.Label jLabel7;
    private widget.Label jLabel8;
    private javax.swing.JPanel jPanel3;
    private widget.panelisi panelGlass8;
    private widget.panelisi panelGlass9;
    private widget.Table tbDiet;
    // End of variables declaration//GEN-END:variables

    private static String[] pilihan(List<String[]> referensi) {
        String[] hasil = new String[referensi.size() + 1];
        hasil[0] = "-";
        for (int i = 0; i < referensi.size(); i++) {
            hasil[i + 1] = referensi.get(i)[3] + " (" + referensi.get(i)[1] + ")";
        }
        return hasil;
    }

    private static int pilih(List<String[]> referensi, DefaultComboBoxModel<String> model, String code, String system, String display) {
        if (code.isBlank()) {
            return 0;
        }
        for (int i = 0; i < referensi.size(); i++) {
            if (referensi.get(i)[1].equals(code)) {
                return i + 1;
            }
        }
        referensi.add(new String[] {system, code, display, display});
        model.addElement(display + " (" + code + ")");
        return referensi.size();
    }

    private void tampil() {
        String cari = TCari.getText().trim();
        List<Object[]> data = new ArrayList<>();
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select diet.kd_diet, diet.nama_diet, ifnull(m.jenis_code, '') as jenis_code, ifnull(m.jenis_system, '') as jenis_system, " +
            "ifnull(m.jenis_display, '') as jenis_display, ifnull(m.bentuk_code, '') as bentuk_code, ifnull(m.bentuk_system, '') as bentuk_system, " +
            "ifnull(m.bentuk_display, '') as bentuk_display from diet left join satu_sehat_mapping_diet_smc m on diet.kd_diet = m.kd_diet " +
            (cari.isEmpty() ? "" : "where diet.kd_diet like ? or diet.nama_diet like ? or m.jenis_display like ? or m.bentuk_display like ? ") +
            "order by diet.kd_diet"
        )) {
            if (!cari.isEmpty()) {
                for (int i = 1; i <= 4; i++) {
                    ps.setString(i, "%" + cari + "%");
                }
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    data.add(new Object[] {
                        rs.getString("kd_diet"), rs.getString("nama_diet"), rs.getString("jenis_code"), rs.getString("jenis_system"), rs.getString("jenis_display"),
                        rs.getString("bentuk_code"), rs.getString("bentuk_system"), rs.getString("bentuk_display")
                    });
                }
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
        SwingUtilities.invokeLater(() -> {
            tabMode.setRowCount(0);
            data.forEach(tabMode::addRow);
            LCount.setText(String.valueOf(tabMode.getRowCount()));
        });
    }

    private void getData() {
        int baris = tbDiet.getSelectedRow();
        if (baris < 0) {
            return;
        }
        baris = tbDiet.convertRowIndexToModel(baris);
        KdDiet.setText(tabMode.getValueAt(baris, 0).toString());
        NmDiet.setText(tabMode.getValueAt(baris, 1).toString());
        CmbJenis.setSelectedIndex(pilih(pilihanJenis, modelJenis, tabMode.getValueAt(baris, 2).toString(), tabMode.getValueAt(baris, 3).toString(), tabMode.getValueAt(baris, 4).toString()));
        CmbBentuk.setSelectedIndex(pilih(pilihanBentuk, modelBentuk, tabMode.getValueAt(baris, 5).toString(), tabMode.getValueAt(baris, 6).toString(), tabMode.getValueAt(baris, 7).toString()));
    }

    private boolean isValidInput() {
        if (KdDiet.getText().isBlank()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih diet dari tabel terlebih dahulu..!!");
            tbDiet.requestFocus();
            return false;
        }
        if (0 == CmbJenis.getSelectedIndex() && 0 == CmbBentuk.getSelectedIndex()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih jenis diet dan/atau bentuk makanan..!!");
            CmbJenis.requestFocus();
            return false;
        }
        return true;
    }

    private String[] nilaiMapping(String kdDiet) {
        String[] jenis = 0 == CmbJenis.getSelectedIndex() ? new String[] {null, null, null} : pilihanJenis.get(CmbJenis.getSelectedIndex() - 1);
        String[] bentuk = 0 == CmbBentuk.getSelectedIndex() ? new String[] {null, null, null} : pilihanBentuk.get(CmbBentuk.getSelectedIndex() - 1);
        return new String[] {kdDiet, jenis[1], jenis[0], jenis[2], bentuk[1], bentuk[0], bentuk[2]};
    }

    public void emptTeks() {
        KdDiet.setText("");
        NmDiet.setText("");
        CmbJenis.setSelectedIndex(0);
        CmbBentuk.setSelectedIndex(0);
        ChkInput.setSelected(true);
        isForm();
    }

    public void isCek() {
        BtnSimpan.setEnabled(akses.getsatu_sehat_mapping_diet_smc());
        BtnHapus.setEnabled(akses.getsatu_sehat_mapping_diet_smc());
        BtnEdit.setEnabled(akses.getsatu_sehat_mapping_diet_smc());
    }

    private void isForm() {
        if (ChkInput.isSelected()) {
            ChkInput.setVisible(false);
            PanelInput.setPreferredSize(new Dimension(WIDTH, 125));
            FormInput.setVisible(true);
            ChkInput.setVisible(true);
        } else {
            ChkInput.setVisible(false);
            PanelInput.setPreferredSize(new Dimension(WIDTH, 20));
            FormInput.setVisible(false);
            ChkInput.setVisible(true);
        }
    }

    private void runBackground(Runnable task) {
        if (ceksukses) {
            return;
        }
        if (executor.isShutdown() || executor.isTerminated()) {
            return;
        }
        if (!isDisplayable()) {
            return;
        }

        ceksukses = true;
        setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));

        try {
            executor.submit(() -> {
                try {
                    task.run();
                } finally {
                    ceksukses = false;
                    SwingUtilities.invokeLater(() -> {
                        if (isDisplayable()) {
                            setCursor(Cursor.getDefaultCursor());
                        }
                    });
                }
            });
        } catch (RejectedExecutionException ex) {
            ceksukses = false;
        }
    }

    @Override
    public void dispose() {
        executor.shutdownNow();
        super.dispose();
    }
}
