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
import keuangan.DlgJnsPerawatanRalan;
import simrskhanza.DlgCariPoli;

public final class SatuSehatMapingHomeCareSMC extends javax.swing.JDialog {
    private static final String BELUM_DIPETAKAN = "Belum Dipetakan";
    private final DefaultTableModel tabModePoli, tabModeTindakan;
    private final sekuel Sequel = new sekuel();
    private final validasi Valid = new validasi();
    private final Connection koneksi = koneksiDB.condb();
    private final ExecutorService executor = Executors.newSingleThreadExecutor();
    private volatile boolean ceksukses = false;

    public SatuSehatMapingHomeCareSMC(java.awt.Frame parent, boolean modal) {
        super(parent, modal);
        initComponents();

        this.setLocation(8, 1);
        setSize(628, 674);

        tabModePoli = new DefaultTableModel(null, new Object[] {"Kode Poli", "Nama Poliklinik", "ID Lokasi Satu Sehat"}) {
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex) {
                return false;
            }
        };
        aturTabel(tbPoli, tabModePoli, new int[] {80, 250, 250});

        tabModeTindakan = new DefaultTableModel(null, new Object[] {"Kode Tindakan", "Nama Tindakan", "Poliklinik", "Peran"}) {
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex) {
                return false;
            }
        };
        aturTabel(tbTindakan, tabModeTindakan, new int[] {110, 350, 200, 110});

        TCari.setDocument(new batasInput((byte) 100).getKata(TCari));
    }

    private static void aturTabel(widget.Table tabel, DefaultTableModel model, int[] lebar) {
        tabel.setModel(model);
        tabel.setPreferredScrollableViewportSize(new Dimension(500, 500));
        tabel.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);
        for (int i = 0; i < lebar.length; i++) {
            tabel.getColumnModel().getColumn(i).setPreferredWidth(lebar[i]);
        }
        tabel.setDefaultRenderer(Object.class, new WarnaTable());
    }

    @SuppressWarnings("unchecked")
    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {

        internalFrame1 = new widget.InternalFrame();
        TabRawat = new widget.TabPane();
        PanelPoli = new javax.swing.JPanel();
        FormInputPoli = new widget.PanelBiasa();
        jLabel4 = new widget.Label();
        KdPoli = new widget.TextBox();
        NmPoli = new widget.TextBox();
        BtnCariPoli = new widget.Button();
        ScrollPoli = new widget.ScrollPane();
        tbPoli = new widget.Table();
        PanelTindakan = new javax.swing.JPanel();
        FormInputTindakan = new widget.PanelBiasa();
        jLabel5 = new widget.Label();
        KdTindakan = new widget.TextBox();
        NmTindakan = new widget.TextBox();
        BtnCariTindakan = new widget.Button();
        jLabel8 = new widget.Label();
        CmbPeran = new widget.ComboBox();
        ScrollTindakan = new widget.ScrollPane();
        tbTindakan = new widget.Table();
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

        setDefaultCloseOperation(javax.swing.WindowConstants.DISPOSE_ON_CLOSE);
        setUndecorated(true);
        setResizable(false);
        addWindowListener(new java.awt.event.WindowAdapter() {
            public void windowOpened(java.awt.event.WindowEvent evt) {
                formWindowOpened(evt);
            }
        });

        internalFrame1.setBorder(javax.swing.BorderFactory.createTitledBorder(javax.swing.BorderFactory.createLineBorder(new java.awt.Color(240, 245, 235)), "::[ Mapping Home Care Satu Sehat ]::", javax.swing.border.TitledBorder.DEFAULT_JUSTIFICATION, javax.swing.border.TitledBorder.DEFAULT_POSITION, new java.awt.Font("Tahoma", 0, 11), new java.awt.Color(50, 50, 50))); // NOI18N
        internalFrame1.setName("internalFrame1"); // NOI18N
        internalFrame1.setLayout(new java.awt.BorderLayout(1, 1));

        TabRawat.setName("TabRawat"); // NOI18N
        TabRawat.addChangeListener(new javax.swing.event.ChangeListener() {
            public void stateChanged(javax.swing.event.ChangeEvent evt) {
                TabRawatStateChanged(evt);
            }
        });

        PanelPoli.setName("PanelPoli"); // NOI18N
        PanelPoli.setOpaque(false);
        PanelPoli.setLayout(new java.awt.BorderLayout(1, 1));

        FormInputPoli.setName("FormInputPoli"); // NOI18N
        FormInputPoli.setPreferredSize(new java.awt.Dimension(100, 43));
        FormInputPoli.setLayout(null);

        jLabel4.setText("Poliklinik :");
        jLabel4.setName("jLabel4"); // NOI18N
        FormInputPoli.add(jLabel4);
        jLabel4.setBounds(0, 10, 75, 23);

        KdPoli.setEditable(false);
        KdPoli.setName("KdPoli"); // NOI18N
        FormInputPoli.add(KdPoli);
        KdPoli.setBounds(78, 10, 70, 23);

        NmPoli.setEditable(false);
        NmPoli.setName("NmPoli"); // NOI18N
        FormInputPoli.add(NmPoli);
        NmPoli.setBounds(151, 10, 300, 23);

        BtnCariPoli.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/190.png"))); // NOI18N
        BtnCariPoli.setMnemonic('1');
        BtnCariPoli.setToolTipText("Cari poliklinik (Alt+1)");
        BtnCariPoli.setName("BtnCariPoli"); // NOI18N
        BtnCariPoli.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnCariPoliActionPerformed(evt);
            }
        });
        BtnCariPoli.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnCariPoliKeyPressed(evt);
            }
        });
        FormInputPoli.add(BtnCariPoli);
        BtnCariPoli.setBounds(454, 10, 28, 23);

        PanelPoli.add(FormInputPoli, java.awt.BorderLayout.PAGE_START);

        ScrollPoli.setName("ScrollPoli"); // NOI18N
        ScrollPoli.setOpaque(true);

        tbPoli.setToolTipText("Silahkan klik untuk memilih data yang mau diedit ataupun dihapus");
        tbPoli.setName("tbPoli"); // NOI18N
        tbPoli.addMouseListener(new java.awt.event.MouseAdapter() {
            public void mouseClicked(java.awt.event.MouseEvent evt) {
                tbPoliMouseClicked(evt);
            }
        });
        tbPoli.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyReleased(java.awt.event.KeyEvent evt) {
                tbPoliKeyReleased(evt);
            }
        });
        ScrollPoli.setViewportView(tbPoli);

        PanelPoli.add(ScrollPoli, java.awt.BorderLayout.CENTER);

        TabRawat.addTab("Poliklinik", PanelPoli);

        PanelTindakan.setName("PanelTindakan"); // NOI18N
        PanelTindakan.setOpaque(false);
        PanelTindakan.setLayout(new java.awt.BorderLayout(1, 1));

        FormInputTindakan.setName("FormInputTindakan"); // NOI18N
        FormInputTindakan.setPreferredSize(new java.awt.Dimension(100, 73));
        FormInputTindakan.setLayout(null);

        jLabel5.setText("Tindakan :");
        jLabel5.setName("jLabel5"); // NOI18N
        FormInputTindakan.add(jLabel5);
        jLabel5.setBounds(0, 10, 75, 23);

        KdTindakan.setEditable(false);
        KdTindakan.setName("KdTindakan"); // NOI18N
        FormInputTindakan.add(KdTindakan);
        KdTindakan.setBounds(78, 10, 100, 23);

        NmTindakan.setEditable(false);
        NmTindakan.setName("NmTindakan"); // NOI18N
        FormInputTindakan.add(NmTindakan);
        NmTindakan.setBounds(181, 10, 300, 23);

        BtnCariTindakan.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/190.png"))); // NOI18N
        BtnCariTindakan.setMnemonic('3');
        BtnCariTindakan.setToolTipText("Cari tindakan rawat jalan (Alt+3)");
        BtnCariTindakan.setName("BtnCariTindakan"); // NOI18N
        BtnCariTindakan.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                BtnCariTindakanActionPerformed(evt);
            }
        });
        BtnCariTindakan.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                BtnCariTindakanKeyPressed(evt);
            }
        });
        FormInputTindakan.add(BtnCariTindakan);
        BtnCariTindakan.setBounds(484, 10, 28, 23);

        jLabel8.setText("Peran :");
        jLabel8.setName("jLabel8"); // NOI18N
        FormInputTindakan.add(jLabel8);
        jLabel8.setBounds(0, 40, 75, 23);

        CmbPeran.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "", "Dokter", "Perawat" }));
        CmbPeran.setName("CmbPeran"); // NOI18N
        CmbPeran.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyPressed(java.awt.event.KeyEvent evt) {
                CmbPeranKeyPressed(evt);
            }
        });
        FormInputTindakan.add(CmbPeran);
        CmbPeran.setBounds(78, 40, 100, 23);

        PanelTindakan.add(FormInputTindakan, java.awt.BorderLayout.PAGE_START);

        ScrollTindakan.setName("ScrollTindakan"); // NOI18N
        ScrollTindakan.setOpaque(true);

        tbTindakan.setToolTipText("Silahkan klik untuk memilih data yang mau diedit ataupun dihapus");
        tbTindakan.setName("tbTindakan"); // NOI18N
        tbTindakan.addMouseListener(new java.awt.event.MouseAdapter() {
            public void mouseClicked(java.awt.event.MouseEvent evt) {
                tbTindakanMouseClicked(evt);
            }
        });
        tbTindakan.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyReleased(java.awt.event.KeyEvent evt) {
                tbTindakanKeyReleased(evt);
            }
        });
        ScrollTindakan.setViewportView(tbTindakan);

        PanelTindakan.add(ScrollTindakan, java.awt.BorderLayout.CENTER);

        TabRawat.addTab("Tindakan", PanelTindakan);

        internalFrame1.add(TabRawat, java.awt.BorderLayout.CENTER);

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

        getContentPane().add(internalFrame1, java.awt.BorderLayout.CENTER);

        pack();
    }// </editor-fold>//GEN-END:initComponents

    private void tbPoliMouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tbPoliMouseClicked
        if (tabModePoli.getRowCount() != 0) {
            getDataPoli();
        }
    }//GEN-LAST:event_tbPoliMouseClicked

    private void tbPoliKeyReleased(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_tbPoliKeyReleased
        if (tabModePoli.getRowCount() != 0 && (KeyEvent.VK_ENTER == evt.getKeyCode() || KeyEvent.VK_UP == evt.getKeyCode() || KeyEvent.VK_DOWN == evt.getKeyCode())) {
            getDataPoli();
        }
    }//GEN-LAST:event_tbPoliKeyReleased

    private void tbTindakanMouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tbTindakanMouseClicked
        if (tabModeTindakan.getRowCount() != 0) {
            getDataTindakan();
        }
    }//GEN-LAST:event_tbTindakanMouseClicked

    private void tbTindakanKeyReleased(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_tbTindakanKeyReleased
        if (tabModeTindakan.getRowCount() != 0 && (KeyEvent.VK_ENTER == evt.getKeyCode() || KeyEvent.VK_UP == evt.getKeyCode() || KeyEvent.VK_DOWN == evt.getKeyCode())) {
            getDataTindakan();
        }
    }//GEN-LAST:event_tbTindakanKeyReleased

    private void TabRawatStateChanged(javax.swing.event.ChangeEvent evt) {//GEN-FIRST:event_TabRawatStateChanged
        if (tabModePoli == null || tabModeTindakan == null) {
            return;
        }
        isCek();
        LCount.setText("" + (isTindakan() ? tabModeTindakan : tabModePoli).getRowCount());
    }//GEN-LAST:event_TabRawatStateChanged

    private void BtnCariPoliActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariPoliActionPerformed
        DlgCariPoli poli = new DlgCariPoli(null, false);
        poli.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosed(WindowEvent e) {
                if (poli.getTable().getSelectedRow() != -1) {
                    KdPoli.setText(poli.getTable().getValueAt(poli.getTable().getSelectedRow(), 0).toString());
                    NmPoli.setText(poli.getTable().getValueAt(poli.getTable().getSelectedRow(), 1).toString());
                }
                BtnCariPoli.requestFocus();
            }
        });
        poli.emptTeks();
        poli.isCek();
        poli.setSize(internalFrame1.getWidth() - 20, internalFrame1.getHeight() - 20);
        poli.setLocationRelativeTo(internalFrame1);
        poli.setVisible(true);
    }//GEN-LAST:event_BtnCariPoliActionPerformed

    private void BtnCariPoliKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariPoliKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnCariPoliActionPerformed(null);
        } else {
            Valid.pindah(evt, TCari, BtnSimpan);
        }
    }//GEN-LAST:event_BtnCariPoliKeyPressed

    private void BtnCariTindakanActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariTindakanActionPerformed
        DlgJnsPerawatanRalan tindakan = new DlgJnsPerawatanRalan(null, false);
        tindakan.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosed(WindowEvent e) {
                if (tindakan.getTable().getSelectedRow() != -1) {
                    KdTindakan.setText(tindakan.getTable().getValueAt(tindakan.getTable().getSelectedRow(), 1).toString());
                    NmTindakan.setText(tindakan.getTable().getValueAt(tindakan.getTable().getSelectedRow(), 2).toString());
                    CmbPeran.setSelectedIndex(0);
                }
                BtnCariTindakan.requestFocus();
            }
        });
        tindakan.getTable().addKeyListener(new KeyAdapter() {
            @Override
            public void keyPressed(KeyEvent e) {
                if (KeyEvent.VK_SPACE == e.getKeyCode()) {
                    tindakan.dispose();
                }
            }
        });
        tindakan.isCek();
        tindakan.setSize(internalFrame1.getWidth() - 20, internalFrame1.getHeight() - 20);
        tindakan.setLocationRelativeTo(internalFrame1);
        tindakan.setVisible(true);
    }//GEN-LAST:event_BtnCariTindakanActionPerformed

    private void BtnCariTindakanKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariTindakanKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnCariTindakanActionPerformed(null);
        } else {
            Valid.pindah(evt, TCari, CmbPeran);
        }
    }//GEN-LAST:event_BtnCariTindakanKeyPressed

    private void CmbPeranKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_CmbPeranKeyPressed
        Valid.pindah(evt, BtnCariTindakan, BtnSimpan);
    }//GEN-LAST:event_CmbPeranKeyPressed

    private void BtnSimpanActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnSimpanActionPerformed
        if (isTindakan()) {
            if (isValidTindakan() && Sequel.menyimpantfNotifSmc("mapping tindakan home care", "satu_sehat_mapping_homecare_tindakan_smc", "kd_jenis_prw, peran",
                KdTindakan.getText(), CmbPeran.getSelectedItem().toString())) {
                emptTeks();
                runBackground(this::tampil);
            }
        } else if (KdPoli.getText().isBlank()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih poliklinik terlebih dahulu..!!");
            BtnCariPoli.requestFocus();
        } else if (Sequel.menyimpantfNotifSmc("poliklinik home care", "satu_sehat_mapping_homecare_poli_smc", "kd_poli", KdPoli.getText())) {
            emptTeks();
            runBackground(this::tampil);
        }
    }//GEN-LAST:event_BtnSimpanActionPerformed

    private void BtnSimpanKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnSimpanKeyPressed
        if (KeyEvent.VK_SPACE == evt.getKeyCode()) {
            BtnSimpanActionPerformed(null);
        } else {
            if (isTindakan()) {
                Valid.pindah(evt, CmbPeran, BtnBatal);
            } else {
                Valid.pindah(evt, BtnCariPoli, BtnBatal);
            }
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
        if (isTindakan()) {
            if (KdTindakan.getText().isBlank()) {
                JOptionPane.showMessageDialog(rootPane, "Silahkan pilih tindakan yang mappingnya mau dihapus..!!");
                tbTindakan.requestFocus();
            } else if (Sequel.menghapustfSmc("satu_sehat_mapping_homecare_tindakan_smc", "kd_jenis_prw = ?", KdTindakan.getText())) {
                emptTeks();
                runBackground(this::tampil);
            } else {
                JOptionPane.showMessageDialog(rootPane, "Tindakan " + NmTindakan.getText() + " belum dipetakan..!!");
            }
        } else if (KdPoli.getText().isBlank()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih poliklinik yang mappingnya mau dihapus..!!");
            tbPoli.requestFocus();
        } else if (Sequel.menghapustfSmc("satu_sehat_mapping_homecare_poli_smc", "kd_poli = ?", KdPoli.getText())) {
            emptTeks();
            runBackground(this::tampil);
        } else {
            JOptionPane.showMessageDialog(rootPane, "Poliklinik " + NmPoli.getText() + " belum dipetakan sebagai home care..!!");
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
        if (!isTindakan() || !isValidTindakan()) {
            return;
        }
        if (Sequel.mengupdatetfSmc("satu_sehat_mapping_homecare_tindakan_smc", "peran = ?", "kd_jenis_prw = ?", CmbPeran.getSelectedItem().toString(), KdTindakan.getText())) {
            emptTeks();
            runBackground(this::tampil);
        } else {
            JOptionPane.showMessageDialog(rootPane, "Tindakan " + NmTindakan.getText() + " belum dipetakan, silahkan simpan terlebih dahulu..!!");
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
            (isTindakan() ? tbTindakan : tbPoli).requestFocus();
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

    private void formWindowOpened(java.awt.event.WindowEvent evt) {//GEN-FIRST:event_formWindowOpened
        runBackground(this::tampil);
        if ("aktif".equals(koneksiDB.CARICEPAT())) {
            TCari.getDocument().addDocumentListener(new javax.swing.event.DocumentListener() {
                @Override
                public void insertUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        runBackground(SatuSehatMapingHomeCareSMC.this::tampil);
                    }
                }

                @Override
                public void removeUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        runBackground(SatuSehatMapingHomeCareSMC.this::tampil);
                    }
                }

                @Override
                public void changedUpdate(DocumentEvent e) {
                    if (TCari.getText().length() > 2) {
                        runBackground(SatuSehatMapingHomeCareSMC.this::tampil);
                    }
                }
            });
        }
    }//GEN-LAST:event_formWindowOpened

    public static void main(String args[]) {
        java.awt.EventQueue.invokeLater(() -> {
            SatuSehatMapingHomeCareSMC dialog = new SatuSehatMapingHomeCareSMC(new javax.swing.JFrame(), true);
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
    private widget.Button BtnCariPoli;
    private widget.Button BtnCariTindakan;
    private widget.Button BtnEdit;
    private widget.Button BtnHapus;
    private widget.Button BtnKeluar;
    private widget.Button BtnSimpan;
    private widget.ComboBox CmbPeran;
    private widget.PanelBiasa FormInputPoli;
    private widget.PanelBiasa FormInputTindakan;
    private widget.TextBox KdPoli;
    private widget.TextBox KdTindakan;
    private widget.Label LCount;
    private widget.TextBox NmPoli;
    private widget.TextBox NmTindakan;
    private javax.swing.JPanel PanelPoli;
    private javax.swing.JPanel PanelTindakan;
    private widget.ScrollPane ScrollPoli;
    private widget.ScrollPane ScrollTindakan;
    private widget.TextBox TCari;
    private widget.TabPane TabRawat;
    private widget.InternalFrame internalFrame1;
    private widget.Label jLabel4;
    private widget.Label jLabel5;
    private widget.Label jLabel6;
    private widget.Label jLabel7;
    private widget.Label jLabel8;
    private javax.swing.JPanel jPanel3;
    private widget.panelisi panelGlass8;
    private widget.panelisi panelGlass9;
    private widget.Table tbPoli;
    private widget.Table tbTindakan;
    // End of variables declaration//GEN-END:variables

    private boolean isTindakan() {
        return 1 == TabRawat.getSelectedIndex();
    }

    private void tampil() {
        String cari = TCari.getText().trim();
        List<Object[]> poli = new ArrayList<>();
        List<Object[]> tindakan = new ArrayList<>();
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select p.kd_poli, p.nm_poli, ifnull(l.id_lokasi_satusehat, '') as id_lokasi_satusehat from satu_sehat_mapping_homecare_poli_smc hp inner join poliklinik p " +
            "on p.kd_poli = hp.kd_poli left join satu_sehat_mapping_lokasi_ralan l on l.kd_poli = hp.kd_poli " + (cari.isBlank() ? "" : "where p.kd_poli like ? or p.nm_poli like ? ") +
            "order by p.kd_poli"
        )) {
            if (!cari.isBlank()) {
                ps.setString(1, "%" + cari + "%");
                ps.setString(2, "%" + cari + "%");
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    poli.add(new Object[] {rs.getString("kd_poli"), rs.getString("nm_poli"), rs.getString("id_lokasi_satusehat")});
                }
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select j.kd_jenis_prw, j.nm_perawatan, ifnull(p.nm_poli, '') as nm_poli, ifnull(m.peran, '') as peran from (select kd_jenis_prw from " +
            "satu_sehat_mapping_homecare_tindakan_smc union select j.kd_jenis_prw from jns_perawatan j inner join satu_sehat_mapping_homecare_poli_smc hp on hp.kd_poli = j.kd_poli " +
            "where j.status = '1' union select t.kd_jenis_prw from reg_periksa r inner join satu_sehat_mapping_homecare_poli_smc hp on hp.kd_poli = r.kd_poli inner join rawat_jl_dr t " +
            "on t.no_rawat = r.no_rawat union select t.kd_jenis_prw from reg_periksa r inner join satu_sehat_mapping_homecare_poli_smc hp on hp.kd_poli = r.kd_poli inner join " +
            "rawat_jl_pr t on t.no_rawat = r.no_rawat union select t.kd_jenis_prw from reg_periksa r inner join satu_sehat_mapping_homecare_poli_smc hp on hp.kd_poli = r.kd_poli " +
            "inner join rawat_jl_drpr t on t.no_rawat = r.no_rawat) k inner join jns_perawatan j on j.kd_jenis_prw = k.kd_jenis_prw left join poliklinik p on p.kd_poli = j.kd_poli " +
            "left join satu_sehat_mapping_homecare_tindakan_smc m on m.kd_jenis_prw = j.kd_jenis_prw " + (cari.isBlank() ? "" : "where j.kd_jenis_prw like ? or " +
            "j.nm_perawatan like ? or p.nm_poli like ? or m.peran like ? ") + "order by m.peran is not null, j.nm_perawatan"
        )) {
            if (!cari.isBlank()) {
                ps.setString(1, "%" + cari + "%");
                ps.setString(2, "%" + cari + "%");
                ps.setString(3, "%" + cari + "%");
                ps.setString(4, "%" + cari + "%");
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    tindakan.add(new Object[] {
                        rs.getString("kd_jenis_prw"), rs.getString("nm_perawatan"), rs.getString("nm_poli"), rs.getString("peran").isBlank() ? BELUM_DIPETAKAN : rs.getString("peran")
                    });
                }
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
        SwingUtilities.invokeLater(() -> {
            tabModePoli.setRowCount(0);
            poli.forEach(tabModePoli::addRow);
            tabModeTindakan.setRowCount(0);
            tindakan.forEach(tabModeTindakan::addRow);
            LCount.setText("" + (isTindakan() ? tabModeTindakan : tabModePoli).getRowCount());
        });
    }

    private void getDataPoli() {
        int row = tbPoli.getSelectedRow();
        if (row < 0) {
            return;
        }

        row = tbPoli.convertRowIndexToModel(row);
        KdPoli.setText(tabModePoli.getValueAt(row, 0).toString());
        NmPoli.setText(tabModePoli.getValueAt(row, 1).toString());
    }

    private void getDataTindakan() {
        int row = tbTindakan.getSelectedRow();
        if (row < 0) {
            return;
        }

        row = tbTindakan.convertRowIndexToModel(row);
        KdTindakan.setText(tabModeTindakan.getValueAt(row, 0).toString());
        NmTindakan.setText(tabModeTindakan.getValueAt(row, 1).toString());
        String peran = tabModeTindakan.getValueAt(row, 3).toString();
        CmbPeran.setSelectedItem(BELUM_DIPETAKAN.equals(peran) ? "" : peran);
    }

    private boolean isValidTindakan() {
        if (KdTindakan.getText().isBlank()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih tindakan terlebih dahulu..!!");
            BtnCariTindakan.requestFocus();

            return false;
        }

        if (CmbPeran.getSelectedItem() == null || CmbPeran.getSelectedItem().toString().isBlank()) {
            JOptionPane.showMessageDialog(rootPane, "Silahkan pilih peran tindakan, dilakukan bersama dokter atau oleh perawat saja..!!");
            CmbPeran.requestFocus();

            return false;
        }

        return true;
    }

    public void emptTeks() {
        KdPoli.setText("");
        NmPoli.setText("");
        KdTindakan.setText("");
        NmTindakan.setText("");
        CmbPeran.setSelectedIndex(0);
    }

    public void isCek() {
        BtnSimpan.setEnabled(akses.getsatu_sehat_mapping_homecare_smc());
        BtnHapus.setEnabled(akses.getsatu_sehat_mapping_homecare_smc());
        BtnEdit.setEnabled(akses.getsatu_sehat_mapping_homecare_smc() && isTindakan());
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
