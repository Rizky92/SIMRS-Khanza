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
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import javax.swing.JOptionPane;
import javax.swing.JTable;
import javax.swing.SwingUtilities;
import javax.swing.event.DocumentEvent;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableColumn;
import simrskhanza.DlgCariDiet;

public final class SatuSehatMapingDietSMC extends javax.swing.JDialog {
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
        BtnValidasi = new widget.Button();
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
        BtnCariSnomedJenis = new widget.Button();
        jLabel8 = new widget.Label();
        KdBentuk = new widget.TextBox();
        TerminologyBentuk = new widget.TextBox();
        NmBentuk = new widget.TextBox();
        BtnCariSnomedBentuk = new widget.Button();
        KdSnomed = new widget.TextBox();
        Terminology = new widget.TextBox();
        NmSnomed = new widget.TextBox();
        BtnCariDiet = new widget.Button();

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

        BtnValidasi.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/checked.png"))); // NOI18N
        BtnValidasi.setMnemonic('V');
        BtnValidasi.setText("Validasi");
        BtnValidasi.setToolTipText("Alt+V");
        BtnValidasi.setName("BtnValidasi"); // NOI18N
        BtnValidasi.setPreferredSize(new java.awt.Dimension(100, 30));
        BtnValidasi.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnValidasiActionPerformed(evt);
            }
        });
        BtnValidasi.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnValidasiKeyPressed(evt);
            }
        });
        panelGlass8.add(BtnValidasi);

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
        jLabel4.setBounds(0, 10, 75, 23);

        KdDiet.setEditable(false);
        KdDiet.setName("KdDiet"); // NOI18N
        FormInput.add(KdDiet);
        KdDiet.setBounds(78, 10, 60, 23);

        NmDiet.setEditable(false);
        NmDiet.setName("NmDiet"); // NOI18N
        FormInput.add(NmDiet);
        NmDiet.setBounds(141, 10, 463, 23);

        jLabel5.setText("Jenis :");
        jLabel5.setName("jLabel5"); // NOI18N
        FormInput.add(jLabel5);
        jLabel5.setBounds(0, 40, 75, 23);

        BtnCariSnomedJenis.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/190.png"))); // NOI18N
        BtnCariSnomedJenis.setMnemonic('3');
        BtnCariSnomedJenis.setToolTipText("Cari jenis diet di SNOMED CT (Alt+3)");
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
        BtnCariSnomedJenis.setBounds(607, 40, 28, 23);

        jLabel8.setText("Bentuk :");
        jLabel8.setName("jLabel8"); // NOI18N
        FormInput.add(jLabel8);
        jLabel8.setBounds(0, 70, 75, 23);

        KdBentuk.setName("KdBentuk"); // NOI18N
        FormInput.add(KdBentuk);
        KdBentuk.setBounds(78, 70, 60, 23);

        TerminologyBentuk.setName("TerminologyBentuk"); // NOI18N
        FormInput.add(TerminologyBentuk);
        TerminologyBentuk.setBounds(141, 70, 230, 23);

        NmBentuk.setName("NmBentuk"); // NOI18N
        FormInput.add(NmBentuk);
        NmBentuk.setBounds(374, 70, 230, 23);

        BtnCariSnomedBentuk.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/190.png"))); // NOI18N
        BtnCariSnomedBentuk.setMnemonic('4');
        BtnCariSnomedBentuk.setToolTipText("Cari bentuk makanan di SNOMED CT (Alt+4)");
        BtnCariSnomedBentuk.setName("BtnCariSnomedBentuk"); // NOI18N
        BtnCariSnomedBentuk.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnCariSnomedBentukActionPerformed(evt);
            }
        });
        BtnCariSnomedBentuk.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnCariSnomedBentukKeyPressed(evt);
            }
        });
        FormInput.add(BtnCariSnomedBentuk);
        BtnCariSnomedBentuk.setBounds(607, 70, 28, 23);

        KdSnomed.setName("KdSnomed"); // NOI18N
        FormInput.add(KdSnomed);
        KdSnomed.setBounds(78, 40, 60, 23);

        Terminology.setName("Terminology"); // NOI18N
        FormInput.add(Terminology);
        Terminology.setBounds(141, 40, 230, 23);

        NmSnomed.setName("NmSnomed"); // NOI18N
        FormInput.add(NmSnomed);
        NmSnomed.setBounds(374, 40, 230, 23);

        BtnCariDiet.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/190.png"))); // NOI18N
        BtnCariDiet.setMnemonic('1');
        BtnCariDiet.setToolTipText("Cari diet (Alt+1)");
        BtnCariDiet.setName("BtnCariDiet"); // NOI18N
        BtnCariDiet.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnCariDietActionPerformed(evt);
            }
        });
        BtnCariDiet.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnCariDietKeyPressed(evt);
            }
        });
        FormInput.add(BtnCariDiet);
        BtnCariDiet.setBounds(607, 10, 28, 23);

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
            Valid.pindah(evt, BtnCariSnomedBentuk, BtnBatal);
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
            Valid.pindah(evt, BtnHapus, BtnValidasi);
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
            Valid.pindah(evt, BtnValidasi, BtnKeluar);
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

    private void BtnCariSnomedJenisActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariSnomedJenisActionPerformed
        cariSnomed(DlgPencarianSnomedSMC.ECL_JENIS_DIET, KdSnomed, Terminology, NmSnomed, BtnCariSnomedJenis);
    }//GEN-LAST:event_BtnCariSnomedJenisActionPerformed

    private void BtnCariSnomedJenisKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariSnomedJenisKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnCariSnomedJenisActionPerformed(null);
        } else {
            Valid.pindah(evt, BtnCariDiet, BtnCariSnomedBentuk);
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

    private void BtnCariDietActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariDietActionPerformed
        DlgCariDiet diet = new DlgCariDiet(null, false);
        diet.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosed(WindowEvent e) {
                if (diet.getTable().getSelectedRow() != -1) {
                    KdDiet.setText(diet.getTable().getValueAt(diet.getTable().getSelectedRow(), 0).toString());
                    NmDiet.setText(diet.getTable().getValueAt(diet.getTable().getSelectedRow(), 1).toString());
                    BtnCariSnomedJenis.requestFocus();
                }
            }
        });
        diet.emptTeks();
        diet.isCek();
        diet.setSize(internalFrame1.getWidth() - 20, internalFrame1.getHeight() - 20);
        diet.setLocationRelativeTo(internalFrame1);
        diet.setVisible(true);
    }//GEN-LAST:event_BtnCariDietActionPerformed

    private void BtnCariDietKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariDietKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnCariDietActionPerformed(null);
        } else {
            Valid.pindah(evt, TCari, BtnCariSnomedJenis);
        }
    }//GEN-LAST:event_BtnCariDietKeyPressed

    private void BtnValidasiActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnValidasiActionPerformed
        DlgValidasiMappingSMC validasi = new DlgValidasiMappingSMC(null, false, DlgValidasiMappingSMC.SUMBER_DIET);
        validasi.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosed(WindowEvent e) {
                runBackground(SatuSehatMapingDietSMC.this::tampil);
                BtnValidasi.requestFocus();
            }
        });
        validasi.setData(tbDiet, new int[] {0, 1, 2, 3, 4, 5, 6, 7});
        validasi.setSize(internalFrame1.getWidth() - 20, internalFrame1.getHeight() - 20);
        validasi.setLocationRelativeTo(internalFrame1);
        validasi.isCek();
        validasi.setVisible(true);
    }//GEN-LAST:event_BtnValidasiActionPerformed

    private void BtnValidasiKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnValidasiKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnValidasiActionPerformed(null);
        } else {
            Valid.pindah(evt, BtnEdit, BtnAll);
        }
    }//GEN-LAST:event_BtnValidasiKeyPressed

    private void BtnCariSnomedBentukActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariSnomedBentukActionPerformed
        cariSnomed(DlgPencarianSnomedSMC.ECL_BENTUK_DIET, KdBentuk, TerminologyBentuk, NmBentuk, BtnCariSnomedBentuk);
    }//GEN-LAST:event_BtnCariSnomedBentukActionPerformed

    private void BtnCariSnomedBentukKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariSnomedBentukKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnCariSnomedBentukActionPerformed(null);
        } else {
            Valid.pindah(evt, BtnCariSnomedJenis, BtnSimpan);
        }
    }//GEN-LAST:event_BtnCariSnomedBentukKeyPressed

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
    private widget.Button BtnCariDiet;
    private widget.Button BtnCariSnomedBentuk;
    private widget.Button BtnCariSnomedJenis;
    private widget.Button BtnEdit;
    private widget.Button BtnHapus;
    private widget.Button BtnKeluar;
    private widget.Button BtnSimpan;
    private widget.Button BtnValidasi;
    private widget.CekBox ChkInput;
    private widget.PanelBiasa FormInput;
    private widget.TextBox KdBentuk;
    private widget.TextBox KdDiet;
    private widget.TextBox KdSnomed;
    private widget.Label LCount;
    private widget.TextBox NmBentuk;
    private widget.TextBox NmDiet;
    private widget.TextBox NmSnomed;
    private javax.swing.JPanel PanelInput;
    private widget.ScrollPane Scroll;
    private widget.TextBox TCari;
    private widget.TextBox Terminology;
    private widget.TextBox TerminologyBentuk;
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

    private void tampil() {
        String cari = TCari.getText().trim();
        List<Object[]> baris = new ArrayList<>();
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select diet.kd_diet, diet.nama_diet, ifnull(m.jenis_code, '') as jenis_code, ifnull(m.jenis_system, '') as jenis_system, ifnull(m.jenis_display, '') as jenis_display, " +
            "ifnull(m.bentuk_code, '') as bentuk_code, ifnull(m.bentuk_system, '') as bentuk_system, ifnull(m.bentuk_display, '') as bentuk_display from diet inner join " +
            "satu_sehat_mapping_diet_smc m on diet.kd_diet = m.kd_diet " + (cari.isBlank() ? "" : "where diet.kd_diet like ? or diet.nama_diet like ? or m.jenis_display " +
            "like ? or m.bentuk_display like ? ") + "order by diet.kd_diet"
        )) {
            int p = 0;
            if (!cari.isBlank()) {
                ps.setString(++p, "%" + cari + "%");
                ps.setString(++p, "%" + cari + "%");
                ps.setString(++p, "%" + cari + "%");
                ps.setString(++p, "%" + cari + "%");
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    baris.add(new Object[] {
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
            baris.forEach(tabMode::addRow);
            LCount.setText("" + tabMode.getRowCount());
        });
    }

    private void getData() {
        int row = tbDiet.getSelectedRow();
        if (row < 0) {
            return;
        }

        row = tbDiet.convertRowIndexToModel(row);
        KdDiet.setText(tabMode.getValueAt(row, 0).toString());
        NmDiet.setText(tabMode.getValueAt(row, 1).toString());
        KdSnomed.setText(tabMode.getValueAt(row, 2).toString());
        Terminology.setText(tabMode.getValueAt(row, 3).toString());
        NmSnomed.setText(tabMode.getValueAt(row, 4).toString());
        KdBentuk.setText(tabMode.getValueAt(row, 5).toString());
        TerminologyBentuk.setText(tabMode.getValueAt(row, 6).toString());
        NmBentuk.setText(tabMode.getValueAt(row, 7).toString());
    }

    private boolean isValidInput() {
        if (KdDiet.getText().isBlank()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih diet terlebih dahulu..!!");
            BtnCariDiet.requestFocus();

            return false;
        }

        if (!isLengkap(KdSnomed, Terminology, NmSnomed)) {
            JOptionPane.showMessageDialog(rootPane, "Kode, system, dan display jenis diet harus diisi semua..!!");
            BtnCariSnomedJenis.requestFocus();

            return false;
        }

        if (!isLengkap(KdBentuk, TerminologyBentuk, NmBentuk)) {
            JOptionPane.showMessageDialog(rootPane, "Kode, system, dan display bentuk makanan harus diisi semua..!!");
            BtnCariSnomedBentuk.requestFocus();

            return false;
        }

        if (KdSnomed.getText().isBlank() && KdBentuk.getText().isBlank()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih jenis diet dan/atau bentuk makanan..!!");
            BtnCariSnomedJenis.requestFocus();

            return false;
        }

        return true;
    }

    private static boolean isLengkap(widget.TextBox code, widget.TextBox system, widget.TextBox display) {
        return code.getText().isBlank() == system.getText().isBlank() && code.getText().isBlank() == display.getText().isBlank();
    }

    private static String[] nilai(widget.TextBox code, widget.TextBox system, widget.TextBox display) {
        return code.getText().isBlank() ? new String[] {null, null, null} : new String[] {code.getText().trim(), system.getText().trim(), display.getText().trim()};
    }

    private String[] nilaiMapping(String kdDiet) {
        String[] jenis = nilai(KdSnomed, Terminology, NmSnomed);
        String[] bentuk = nilai(KdBentuk, TerminologyBentuk, NmBentuk);

        return new String[] {kdDiet, jenis[0], jenis[1], jenis[2], bentuk[0], bentuk[1], bentuk[2]};
    }

    private void cariSnomed(String ecl, widget.TextBox code, widget.TextBox system, widget.TextBox display, widget.Button tombol) {
        DlgPencarianSnomedSMC snomed = new DlgPencarianSnomedSMC(null, false);
        snomed.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosed(WindowEvent e) {
                if (snomed.hasSelectedRow()) {
                    code.setText(snomed.getSelectedValue(0).toString());
                    system.setText(snomed.getSelectedValue(1).toString());
                    display.setText(snomed.getSelectedValue(2).toString());
                }
                tombol.requestFocus();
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
        snomed.setParameter(ecl);
        snomed.setVisible(true);
    }

    public void emptTeks() {
        KdDiet.setText("");
        NmDiet.setText("");
        KdSnomed.setText("");
        Terminology.setText("");
        NmSnomed.setText("");
        KdBentuk.setText("");
        TerminologyBentuk.setText("");
        NmBentuk.setText("");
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
