/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

/*
 * DlgJnsPerawatanRalan.java
 *
 * Created on May 22, 2010, 11:58:21 PM
 */

package bridging;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import fungsi.WarnaTable;
import fungsi.akses;
import fungsi.batasInput;
import fungsi.cachelogo;
import fungsi.koneksiDB;
import fungsi.sekuel;
import fungsi.validasi;
import java.awt.Cursor;
import java.awt.Dimension;
import java.awt.event.KeyEvent;
import java.awt.event.WindowAdapter;
import java.awt.event.WindowEvent;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import javax.swing.JButton;
import javax.swing.JDialog;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JProgressBar;
import javax.swing.JTable;
import javax.swing.SwingUtilities;
import javax.swing.SwingWorker;
import javax.swing.event.DocumentEvent;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableColumn;
import javax.swing.text.Document;
import javax.swing.text.html.HTMLEditorKit;
import javax.swing.text.html.StyleSheet;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;

/**
 *
 * @author dosen
 */
public final class MobileJKNPembatalanPendaftaran extends javax.swing.JDialog {
    private final DefaultTableModel tabMode;
    private sekuel Sequel=new sekuel();
    private validasi Valid=new validasi();
    private Connection koneksi=koneksiDB.condb();
    private PreparedStatement ps;
    private ResultSet rs;
    private final ExecutorService executor = Executors.newSingleThreadExecutor();
    private volatile boolean ceksukses = false;
    private final ApiMobileJKN apiSmc = new ApiMobileJKN();
    private final ObjectMapper mapperSmc = new ObjectMapper();

    /** Creates new form DlgJnsPerawatanRalan
     * @param parent
     * @param modal */
    public MobileJKNPembatalanPendaftaran(java.awt.Frame parent, boolean modal) {
        super(parent, modal);
        initComponents();
        HTMLEditorKit kit = new HTMLEditorKit();
        LoadHTML.setEditable(true);
        LoadHTML.setEditorKit(kit);
        StyleSheet styleSheet = kit.getStyleSheet();
        styleSheet.addRule(
                ".isi td{border-right: 1px solid #e2e7dd;font: 8.5px tahoma;height:12px;border-bottom: 1px solid #e2e7dd;background: #ffffff;color:#323232;}"+
                ".isi2 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#323232;}"+
                ".isi3 td{border-right: 1px solid #e2e7dd;font: 8.5px tahoma;height:12px;border-top: 1px solid #e2e7dd;background: #ffffff;color:#323232;}"+
                ".isi4 td{font: 11px tahoma;height:12px;border-top: 1px solid #e2e7dd;background: #ffffff;color:#323232;}"+
                ".isi5 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#AA0000;}"+
                ".isi6 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#FF0000;}"+
                ".isi7 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#C8C800;}"+
                ".isi8 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#00AA00;}"+
                ".isi9 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#969696;}"
        );
        Document doc = kit.createDefaultDocument();
        LoadHTML.setDocument(doc);

        this.setLocation(8,1);
        setSize(628,674);

        tabMode=new DefaultTableModel(null,new Object[]{
            "No.RM","Nama Pasien","No.Rawat Batal","Nomor Referensi","Tanggal Batal","Keterangan","Status Kirim","No.Booking","P"
        }){
            @Override
            public boolean isCellEditable(int rowIndex, int colIndex){
                return 8 == colIndex;
            }

            @Override
            public Class<?> getColumnClass(int columnIndex) {
                if (8 == columnIndex) {
                    return Boolean.class;
                }
                return String.class;
            }
        };
        tbJnsPerawatan.setModel(tabMode);
        tbJnsPerawatan.setPreferredScrollableViewportSize(new Dimension(500,500));
        tbJnsPerawatan.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);

        for (int i = 0; i < tabMode.getColumnCount(); i++) {
            TableColumn column = tbJnsPerawatan.getColumnModel().getColumn(i);
            if(i==0){
                column.setPreferredWidth(70);
            }else if(i==1){
                column.setPreferredWidth(165);
            }else if(i==2){
                column.setPreferredWidth(110);
            }else if(i==3){
                column.setPreferredWidth(125);
            }else if(i==4){
                column.setPreferredWidth(117);
            }else if(i==5){
                column.setPreferredWidth(300);
            }else if(i==6){
                column.setPreferredWidth(90);
            }else if(i==7){
                column.setPreferredWidth(110);
            } else if (8 == i) {
                column.setPreferredWidth(20);
            }
        }
        tbJnsPerawatan.moveColumn(tbJnsPerawatan.convertColumnIndexToView(tabMode.findColumn("P")), tbJnsPerawatan.convertColumnIndexToView(tabMode.findColumn("No.RM")));
        tbJnsPerawatan.setDefaultRenderer(Object.class, new WarnaTable());

        TCari.setDocument(new batasInput((byte)100).getKata(TCari));
    }

    /** This method is called from within the constructor to
     * initialize the form.
     * WARNING: Do NOT modify this code. The content of this method is
     * always regenerated by the Form Editor.
     */
    @SuppressWarnings("unchecked")
    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {

        jPopupMenu1 = new widget.PopupMenu();
        ppKirimUlangBatalAntreanSmc = new widget.MenuItem();
        ppKirimTaskID99Smc = new widget.MenuItem();
        LoadHTML = new widget.editorpane();
        LoadHTML.setBorder(null);
        LoadHTML.setName("LoadHTML"); // NOI18N
        internalFrame1 = new widget.InternalFrame();
        Scroll = new widget.ScrollPane();
        tbJnsPerawatan = new widget.Table();
        panelGlass9 = new widget.panelisi();
        jLabel19 = new widget.Label();
        DTPCari1 = new widget.Tanggal();
        jLabel21 = new widget.Label();
        DTPCari2 = new widget.Tanggal();
        jLabel6 = new widget.Label();
        TCari = new widget.TextBox();
        BtnCari = new widget.Button();
        BtnAll = new widget.Button();
        jLabel7 = new widget.Label();
        LCount = new widget.Label();
        BtnHapus = new widget.Button();
        BtnPrint = new widget.Button();
        BtnKeluar = new widget.Button();

        jPopupMenu1.setName("jPopupMenu1"); // NOI18N

        ppKirimUlangBatalAntreanSmc.setBackground(new java.awt.Color(255, 255, 254));
        ppKirimUlangBatalAntreanSmc.setForeground(new java.awt.Color(50, 50, 50));
        ppKirimUlangBatalAntreanSmc.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppKirimUlangBatalAntreanSmc.setText("Kirim Ulang");
        ppKirimUlangBatalAntreanSmc.setFont(new java.awt.Font("Tahoma", 0, 11)); // NOI18N
        ppKirimUlangBatalAntreanSmc.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        ppKirimUlangBatalAntreanSmc.setHorizontalTextPosition(javax.swing.SwingConstants.RIGHT);
        ppKirimUlangBatalAntreanSmc.setName("ppKirimUlangBatalAntreanSmc"); // NOI18N
        ppKirimUlangBatalAntreanSmc.setPreferredSize(new java.awt.Dimension(150, 26));
        ppKirimUlangBatalAntreanSmc.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppKirimUlangBatalAntreanSmcActionPerformed(evt);
            }
        });
        jPopupMenu1.add(ppKirimUlangBatalAntreanSmc);

        ppKirimTaskID99Smc.setBackground(new java.awt.Color(255, 255, 254));
        ppKirimTaskID99Smc.setForeground(new java.awt.Color(50, 50, 50));
        ppKirimTaskID99Smc.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/category.png"))); // NOI18N
        ppKirimTaskID99Smc.setText("Kirim Task ID 99");
        ppKirimTaskID99Smc.setFont(new java.awt.Font("Tahoma", 0, 11)); // NOI18N
        ppKirimTaskID99Smc.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        ppKirimTaskID99Smc.setHorizontalTextPosition(javax.swing.SwingConstants.RIGHT);
        ppKirimTaskID99Smc.setName("ppKirimTaskID99Smc"); // NOI18N
        ppKirimTaskID99Smc.setPreferredSize(new java.awt.Dimension(150, 26));
        ppKirimTaskID99Smc.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ppKirimTaskID99SmcActionPerformed(evt);
            }
        });
        jPopupMenu1.add(ppKirimTaskID99Smc);

        setDefaultCloseOperation(javax.swing.WindowConstants.DISPOSE_ON_CLOSE);
        setUndecorated(true);
        setResizable(false);
        addWindowListener(new java.awt.event.WindowAdapter() {
            public void windowOpened(java.awt.event.WindowEvent evt) {
                formWindowOpened(evt);
            }
        });

        internalFrame1.setBorder(javax.swing.BorderFactory.createTitledBorder(javax.swing.BorderFactory.createLineBorder(new java.awt.Color(240, 245, 235)), "::[ Batal Pendaftaran Mobile JKN ]::", javax.swing.border.TitledBorder.DEFAULT_JUSTIFICATION, javax.swing.border.TitledBorder.DEFAULT_POSITION, new java.awt.Font("Tahoma", 0, 11), new java.awt.Color(50, 50, 50))); // NOI18N
        internalFrame1.setName("internalFrame1"); // NOI18N
        internalFrame1.setLayout(new java.awt.BorderLayout(1, 1));

        Scroll.setName("Scroll"); // NOI18N
        Scroll.setOpaque(true);

        tbJnsPerawatan.setToolTipText("Silahkan klik untuk memilih data yang mau diedit ataupun dihapus");
        tbJnsPerawatan.setComponentPopupMenu(jPopupMenu1);
        tbJnsPerawatan.setName("tbJnsPerawatan"); // NOI18N
        Scroll.setViewportView(tbJnsPerawatan);

        internalFrame1.add(Scroll, java.awt.BorderLayout.CENTER);

        panelGlass9.setName("panelGlass9"); // NOI18N
        panelGlass9.setPreferredSize(new java.awt.Dimension(44, 44));
        panelGlass9.setLayout(new java.awt.FlowLayout(java.awt.FlowLayout.LEFT, 5, 9));

        jLabel19.setText("Tanggal :");
        jLabel19.setName("jLabel19"); // NOI18N
        jLabel19.setPreferredSize(new java.awt.Dimension(55, 23));
        panelGlass9.add(jLabel19);

        DTPCari1.setForeground(new java.awt.Color(50, 70, 50));
        DTPCari1.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "11-12-2026" }));
        DTPCari1.setDisplayFormat("dd-MM-yyyy");
        DTPCari1.setName("DTPCari1"); // NOI18N
        DTPCari1.setOpaque(false);
        DTPCari1.setPreferredSize(new java.awt.Dimension(90, 23));
        panelGlass9.add(DTPCari1);

        jLabel21.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        jLabel21.setText("s.d.");
        jLabel21.setName("jLabel21"); // NOI18N
        jLabel21.setPreferredSize(new java.awt.Dimension(23, 23));
        panelGlass9.add(jLabel21);

        DTPCari2.setForeground(new java.awt.Color(50, 70, 50));
        DTPCari2.setModel(new javax.swing.DefaultComboBoxModel(new String[] { "11-12-2026" }));
        DTPCari2.setDisplayFormat("dd-MM-yyyy");
        DTPCari2.setName("DTPCari2"); // NOI18N
        DTPCari2.setOpaque(false);
        DTPCari2.setPreferredSize(new java.awt.Dimension(90, 23));
        panelGlass9.add(DTPCari2);

        jLabel6.setText("Key Word :");
        jLabel6.setName("jLabel6"); // NOI18N
        jLabel6.setPreferredSize(new java.awt.Dimension(70, 23));
        panelGlass9.add(jLabel6);

        TCari.setName("TCari"); // NOI18N
        TCari.setPreferredSize(new java.awt.Dimension(160, 23));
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

        BtnAll.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/Search-16x16.png"))); // NOI18N
        BtnAll.setMnemonic('M');
        BtnAll.setToolTipText("Alt+M");
        BtnAll.setName("BtnAll"); // NOI18N
        BtnAll.setPreferredSize(new java.awt.Dimension(28, 23));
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
        panelGlass9.add(BtnAll);

        jLabel7.setText("Record :");
        jLabel7.setName("jLabel7"); // NOI18N
        jLabel7.setPreferredSize(new java.awt.Dimension(65, 23));
        panelGlass9.add(jLabel7);

        LCount.setHorizontalAlignment(javax.swing.SwingConstants.LEFT);
        LCount.setText("0");
        LCount.setName("LCount"); // NOI18N
        LCount.setPreferredSize(new java.awt.Dimension(50, 23));
        panelGlass9.add(LCount);

        BtnHapus.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/stop_f2.png"))); // NOI18N
        BtnHapus.setMnemonic('H');
        BtnHapus.setToolTipText("Alt+H");
        BtnHapus.setName("BtnHapus"); // NOI18N
        BtnHapus.setPreferredSize(new java.awt.Dimension(28, 23));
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
        panelGlass9.add(BtnHapus);

        BtnPrint.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/b_print.png"))); // NOI18N
        BtnPrint.setMnemonic('T');
        BtnPrint.setToolTipText("Alt+T");
        BtnPrint.setName("BtnPrint"); // NOI18N
        BtnPrint.setPreferredSize(new java.awt.Dimension(28, 23));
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
        panelGlass9.add(BtnPrint);

        BtnKeluar.setIcon(new javax.swing.ImageIcon(getClass().getResource("/picture/exit.png"))); // NOI18N
        BtnKeluar.setMnemonic('K');
        BtnKeluar.setToolTipText("Alt+K");
        BtnKeluar.setName("BtnKeluar"); // NOI18N
        BtnKeluar.setPreferredSize(new java.awt.Dimension(28, 23));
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
        panelGlass9.add(BtnKeluar);

        internalFrame1.add(panelGlass9, java.awt.BorderLayout.PAGE_END);

        getContentPane().add(internalFrame1, java.awt.BorderLayout.CENTER);

        pack();
    }// </editor-fold>//GEN-END:initComponents

    private void BtnKeluarActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnKeluarActionPerformed
        dispose();
    }//GEN-LAST:event_BtnKeluarActionPerformed

    private void BtnKeluarKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnKeluarKeyPressed
        if(evt.getKeyCode()==KeyEvent.VK_SPACE){
            dispose();
        }else{Valid.pindah(evt,BtnCari,TCari);}
    }//GEN-LAST:event_BtnKeluarKeyPressed

    private void BtnPrintActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnPrintActionPerformed
        /*
        this.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));
        if(tabMode.getRowCount()==0){
            JOptionPane.showMessageDialog(null,"Maaf, data sudah habis. Tidak ada data yang bisa anda print...!!!!");
            TCari.requestFocus();
        }else if(tabMode.getRowCount()!=0){
            try{
                File g = new File("file2.css");
                BufferedWriter bg = new BufferedWriter(new FileWriter(g));
                bg.write(
                    ".isi td{border-right: 1px solid #e2e7dd;font: 8.5px tahoma;height:12px;border-bottom: 1px solid #e2e7dd;background: #ffffff;color:#323232;}"+
                    ".isi2 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#323232;}"+
                    ".isi3 td{border-right: 1px solid #e2e7dd;font: 8.5px tahoma;height:12px;border-top: 1px solid #e2e7dd;background: #ffffff;color:#323232;}"+
                    ".isi4 td{font: 11px tahoma;height:12px;border-top: 1px solid #e2e7dd;background: #ffffff;color:#323232;}"+
                    ".isi5 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#AA0000;}"+
                    ".isi6 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#FF0000;}"+
                    ".isi7 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#C8C800;}"+
                    ".isi8 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#00AA00;}"+
                    ".isi9 td{font: 8.5px tahoma;border:none;height:12px;background: #ffffff;color:#969696;}"
                );
                bg.close();

                File f;
                BufferedWriter bw;
                StringBuilder htmlContent;

                String pilihan =(String) JOptionPane.showInputDialog(null,"Silahkan pilih laporan..!","Pilihan Cetak",JOptionPane.QUESTION_MESSAGE,null,new Object[]{"Laporan 1 (HTML)","Laporan 2 (WPS)","Laporan 3 (Excel)","Laporan 4 (CSV)","Laporan 5 (Jasper)"},"Laporan 1 (HTML)");
                if(pilihan==null){
                    pilihan="";
                }
                switch (pilihan) {
                    case "Laporan 1 (HTML)":
                        htmlContent = new StringBuilder();
                        htmlContent.append("<tr class='isi2'>").
                                        append("<td valign='top' colspan='7' align='center'>").
                                            append("<font size='4' face='Tahoma'>").append(akses.getnamars()).append("</font><br>").
                                            append(akses.getalamatrs()).append(", ").append(akses.getkabupatenrs()).append(", ").append(akses.getpropinsirs()).append("<br>").
                                            append(akses.getkontakrs()).append(", E-mail : ").append(akses.getemailrs()).append("<br><br>").
                                            append("<font size='2' face='Tahoma'>DATA BATAL PENDAFTARAN MOBILE JKN<br><br></font>").
                                        append("</td>").
                                    append("</tr>").
                                    append("<tr class='isi'>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>No.RM</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Nama Pasien</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>No.Rawat Batal</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Nomor Referensi</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Tanggal Batal</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Keterangan</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Status Kirim</b></td>").
                                    append("</tr>");
                        for(i=0;i<tabMode.getRowCount();i++){
                            htmlContent.append("<tr class='isi'>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,0).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,1).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,2).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,3).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,4).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,5).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,6).toString()).append("</td>").
                                        append("</tr>");
                        }
                        LoadHTML.setText(
                            "<html>"+
                              "<table width='100%' border='0' align='center' cellpadding='1px' cellspacing='0' class='tbl_form'>"+
                               htmlContent.toString()+
                              "</table>"+
                            "</html>"
                        );
                        htmlContent=null;

                        f = new File("DataBatalPendaftaranMobileJKN.html");
                        bw = new BufferedWriter(new FileWriter(f));
                        bw.write(LoadHTML.getText().replaceAll("<head>","<head>"+
                                    "<link href=\"file2.css\" rel=\"stylesheet\" type=\"text/css\" />")
                        );
                        bw.close();
                        LoadHTML.setText("");
                        Desktop.getDesktop().browse(f.toURI());
                        break;
                    case "Laporan 2 (WPS)":
                        htmlContent = new StringBuilder();
                        htmlContent.append("<tr class='isi2'>").
                                        append("<td valign='top' colspan='7' align='center'>").
                                            append("<font size='4' face='Tahoma'>").append(akses.getnamars()).append("</font><br>").
                                            append(akses.getalamatrs()).append(", ").append(akses.getkabupatenrs()).append(", ").append(akses.getpropinsirs()).append("<br>").
                                            append(akses.getkontakrs()).append(", E-mail : ").append(akses.getemailrs()).append("<br><br>").
                                            append("<font size='2' face='Tahoma'>DATA BATAL PENDAFTARAN MOBILE JKN<br><br></font>").
                                        append("</td>").
                                    append("</tr>").
                                    append("<tr class='isi'>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>No.RM</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Nama Pasien</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>No.Rawat Batal</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Nomor Referensi</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Tanggal Batal</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Keterangan</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Status Kirim</b></td>").
                                    append("</tr>");
                        for(i=0;i<tabMode.getRowCount();i++){
                            htmlContent.append("<tr class='isi'>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,0).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,1).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,2).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,3).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,4).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,5).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,6).toString()).append("</td>").
                                        append("</tr>");
                        }
                        LoadHTML.setText(
                            "<html>"+
                              "<table width='100%' border='0' align='center' cellpadding='1px' cellspacing='0' class='tbl_form'>"+
                               htmlContent.toString()+
                              "</table>"+
                            "</html>"
                        );
                        htmlContent=null;

                        f = new File("DataBatalPendaftaranMobileJKN.wps");
                        bw = new BufferedWriter(new FileWriter(f));
                        bw.write(LoadHTML.getText().replaceAll("<head>","<head>"+
                                    "<link href=\"file2.css\" rel=\"stylesheet\" type=\"text/css\" />")
                        );
                        bw.close();
                        LoadHTML.setText("");
                        Valid.panggilUrl2(f.toString());
                        break;
                    case "Laporan 3 (Excel)":
                        htmlContent = new StringBuilder();
                        htmlContent.append("<tr class='isi2'>").
                                        append("<td valign='top' colspan='7' align='center'>").
                                            append("<font size='4' face='Tahoma'>").append(akses.getnamars()).append("</font><br>").
                                            append(akses.getalamatrs()).append(", ").append(akses.getkabupatenrs()).append(", ").append(akses.getpropinsirs()).append("<br>").
                                            append(akses.getkontakrs()).append(", E-mail : ").append(akses.getemailrs()).append("<br><br>").
                                            append("<font size='2' face='Tahoma'>DATA BATAL PENDAFTARAN MOBILE JKN<br><br></font>").
                                        append("</td>").
                                    append("</tr>").
                                    append("<tr class='isi'>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>No.RM</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Nama Pasien</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>No.Rawat Batal</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Nomor Referensi</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Tanggal Batal</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Keterangan</b></td>").
                                        append("<td valign='middle' bgcolor='#FFFAFA' align='center'><b>Status Kirim</b></td>").
                                    append("</tr>");
                        for(i=0;i<tabMode.getRowCount();i++){
                            htmlContent.append("<tr class='isi'>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,0).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,1).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,2).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,3).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,4).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,5).toString()).append("</td>").
                                            append("<td valign='top'>").append(tbJnsPerawatan.getValueAt(i,6).toString()).append("</td>").
                                        append("</tr>");
                        }
                        LoadHTML.setText(
                            "<html>"+
                              "<table width='100%' border='0' align='center' cellpadding='1px' cellspacing='0' class='tbl_form'>"+
                               htmlContent.toString()+
                              "</table>"+
                            "</html>"
                        );
                        htmlContent=null;

                        f = new File("DataBatalPendaftaranMobileJKN.xls");
                        bw = new BufferedWriter(new FileWriter(f));
                        bw.write(LoadHTML.getText().replaceAll("<head>","<head>"+
                                    "<link href=\"file2.css\" rel=\"stylesheet\" type=\"text/css\" />")
                        );
                        bw.close();
                        LoadHTML.setText("");
                        Valid.panggilUrl2(f.toString());
                        break;
                    case "Laporan 4 (CSV)":
                        htmlContent = new StringBuilder();
                        htmlContent.append(
                            "\"No.RM\";\"Nama Pasien\";\"No.Rawat Batal\";\"Nomor Referensi\";\"Tanggal Batal\";\"Keterangan\";\"Status Kirim\"\n"
                        );
                        for(i=0;i<tabMode.getRowCount();i++){
                            htmlContent.append("\"").append(tbJnsPerawatan.getValueAt(i,0).toString()).append("\";\"").append(tbJnsPerawatan.getValueAt(i,1).toString()).append("\";\"").append(tbJnsPerawatan.getValueAt(i,2).toString()).append("\";\"").append(tbJnsPerawatan.getValueAt(i,3).toString()).append("\";\"").append(tbJnsPerawatan.getValueAt(i,4).toString()).append("\";\"").append(tbJnsPerawatan.getValueAt(i,5).toString()).append("\";\"").append(tbJnsPerawatan.getValueAt(i,6).toString()).append("\"\n");
                        }
                        f = new File("DataBatalPendaftaranMobileJKN.csv");
                        bw = new BufferedWriter(new FileWriter(f));
                        bw.write(htmlContent.toString());
                        bw.close();
                        htmlContent=null;
                        Valid.panggilUrl2(f.toString());
                        break;
                    case "Laporan 5 (Jasper)":
                        Map<String, Object> param = new HashMap<>();
                        param.put("namars",akses.getnamars());
                        param.put("alamatrs",akses.getalamatrs());
                        param.put("kotars",akses.getkabupatenrs());
                        param.put("propinsirs",akses.getpropinsirs());
                        param.put("kontakrs",akses.getkontakrs());
                        param.put("emailrs",akses.getemailrs());
                        param.put("logo",cachelogo.getLogo());
                        Valid.MyReportqry("rptBatalPendaftaranMobileJKN.jasper","report","::[ Data Batal Pendaftaran Mobile JKN ]::",
                               "SELECT referensi_mobilejkn_bpjs_batal.no_rkm_medis,pasien.nm_pasien,referensi_mobilejkn_bpjs_batal.no_rawat_batal,"+
                               "referensi_mobilejkn_bpjs_batal.nomorreferensi,referensi_mobilejkn_bpjs_batal.tanggalbatal,referensi_mobilejkn_bpjs_batal.keterangan "+
                               "FROM referensi_mobilejkn_bpjs_batal INNER JOIN pasien ON referensi_mobilejkn_bpjs_batal.no_rkm_medis=pasien.no_rkm_medis "+
                               "WHERE referensi_mobilejkn_bpjs_batal.tanggalbatal BETWEEN '"+Valid.SetTgl(DTPCari1.getSelectedItem()+"")+" 00:00:00' AND '"+Valid.SetTgl(DTPCari2.getSelectedItem()+"")+" 23:59:59' "+(TCari.getText().equals("")?"":
                               "AND (referensi_mobilejkn_bpjs_batal.no_rkm_medis LIKE '%"+Valid.SetCari(TCari.getText())+"%' OR pasien.nm_pasien LIKE '%"+Valid.SetCari(TCari.getText())+"%' OR referensi_mobilejkn_bpjs_batal.no_rawat_batal LIKE '%"+Valid.SetCari(TCari.getText())+"%' OR "+
                               "referensi_mobilejkn_bpjs_batal.nomorreferensi LIKE '%"+Valid.SetCari(TCari.getText())+"%' OR referensi_mobilejkn_bpjs_batal.keterangan LIKE '%"+Valid.SetCari(TCari.getText())+"%') ")+
                               "ORDER BY referensi_mobilejkn_bpjs_batal.tanggalbatal",param);
                        break;
                }
            }catch(Exception e){
                System.out.println("Notifikasi : "+e);
            }
        }
        this.setCursor(Cursor.getDefaultCursor());
        */
        if(ceksukses){
            JOptionPane.showMessageDialog(null,"Proses loading data belum selesai, silahkan tunggu hingga proses loading selesai...!!!!");
            return;
        }
        if(tabMode.getRowCount()==0){
            JOptionPane.showMessageDialog(null,"Maaf, data sudah habis. Tidak ada data yang bisa anda print...!!!!");
            TCari.requestFocus();
        }else if(tabMode.getRowCount()!=0){
            this.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));
            try {
                try (BufferedWriter bw = new BufferedWriter(new FileWriter(new File("file2.css")))) {
                    bw.write(".isi td{border-right: 1px solid #e2e7dd;font: 8.5px tahoma;height:12px;border-bottom: 1px solid #e2e7dd;background: #ffffff;color:#323232;}.head td{border-right: 1px solid #777777;font: 8.5px tahoma;height:10px;border-bottom: 1px solid #e2e7dd;background: #ffffff;color:#323232;}.isi a{text-decoration:none;color:#8b9b95;padding:0 0 0 0px;font-family: Tahoma;font-size: 8.5px;}.isi2 td{font: 8.5px tahoma;height:12px;background: #ffffff;color:#323232;}.isi3 td{border-right: 1px solid #e2e7dd;font: 8.5px tahoma;height:12px;border-top: 1px solid #e2e7dd;background: #ffffff;color:#323232;}.isi4 td{font: 11px tahoma;height:12px;border-top: 1px solid #e2e7dd;background: #ffffff;color:#323232;}");
                    bw.flush();
                }
                String pilihan = (String) JOptionPane.showInputDialog(null, "Silahkan pilih laporan..!", "Pilihan Cetak", JOptionPane.QUESTION_MESSAGE, null, new Object[] {
                    "Laporan 1 (HTML)", "Laporan 2 (WPS)", "Laporan 3 (CSV)", "Laporan 4 (XLSX)", "Laporan 5 (Jasper)"
                }, "Laporan 5 (Jasper)");
                switch (pilihan) {
                    case "Laporan 1 (HTML)":
                        Valid.exportHtmlSmc("BatalPendaftaranMobileJKN.html", "Data Batal Pendaftaran Mobile JKN", tbJnsPerawatan);
                        break;
                    case "Laporan 2 (WPS)":
                        Valid.exportWPSSmc("BatalPendaftaranMobileJKN.wps", "Data Batal Pendaftaran Mobile JKN", tbJnsPerawatan);
                        break;
                    case "Laporan 3 (CSV)":
                        Valid.exportCSVSmc("BatalPendaftaranMobileJKN.csv", tbJnsPerawatan);
                        break;
                    case "Laporan 4 (XLSX)":
                        Valid.exportXlsxSmc("BatalPendaftaranMobileJKN.xlsx", tbJnsPerawatan);
                        break;
                    case "Laporan 5 (Jasper)":
                        Map<String, Object> param = new HashMap<>();
                        param.put("namars",akses.getnamars());
                        param.put("alamatrs",akses.getalamatrs());
                        param.put("kotars",akses.getkabupatenrs());
                        param.put("propinsirs",akses.getpropinsirs());
                        param.put("kontakrs",akses.getkontakrs());
                        param.put("emailrs",akses.getemailrs());
                        param.put("logo",cachelogo.getLogo());
                        Valid.MyReportqry("rptBatalPendaftaranMobileJKN.jasper","report","::[ Data Batal Pendaftaran Mobile JKN ]::",
                               "SELECT referensi_mobilejkn_bpjs_batal.no_rkm_medis,pasien.nm_pasien,referensi_mobilejkn_bpjs_batal.no_rawat_batal,"+
                               "referensi_mobilejkn_bpjs_batal.nomorreferensi,referensi_mobilejkn_bpjs_batal.tanggalbatal,referensi_mobilejkn_bpjs_batal.keterangan "+
                               "FROM referensi_mobilejkn_bpjs_batal INNER JOIN pasien ON referensi_mobilejkn_bpjs_batal.no_rkm_medis=pasien.no_rkm_medis "+
                               "WHERE referensi_mobilejkn_bpjs_batal.tanggalbatal BETWEEN '"+Valid.SetTgl(DTPCari1.getSelectedItem()+"")+" 00:00:00' AND '"+Valid.SetTgl(DTPCari2.getSelectedItem()+"")+" 23:59:59' "+(TCari.getText().equals("")?"":
                               "AND (referensi_mobilejkn_bpjs_batal.no_rkm_medis LIKE '%"+Valid.SetCari(TCari.getText())+"%' OR pasien.nm_pasien LIKE '%"+Valid.SetCari(TCari.getText())+"%' OR referensi_mobilejkn_bpjs_batal.no_rawat_batal LIKE '%"+Valid.SetCari(TCari.getText())+"%' OR "+
                               "referensi_mobilejkn_bpjs_batal.nomorreferensi LIKE '%"+Valid.SetCari(TCari.getText())+"%' OR referensi_mobilejkn_bpjs_batal.keterangan LIKE '%"+Valid.SetCari(TCari.getText())+"%') ")+
                               "ORDER BY referensi_mobilejkn_bpjs_batal.tanggalbatal",param);
                        break;
                }
            } catch (Exception e) {
                System.out.println("Notifikasi : "+e);
            }
            this.setCursor(Cursor.getDefaultCursor());
        }
    }//GEN-LAST:event_BtnPrintActionPerformed

    private void BtnPrintKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnPrintKeyPressed
        if(evt.getKeyCode()==KeyEvent.VK_SPACE){
            BtnPrintActionPerformed(null);
        }else{
            Valid.pindah(evt, BtnCari, BtnKeluar);
        }
    }//GEN-LAST:event_BtnPrintKeyPressed

    private void TCariKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_TCariKeyPressed
        if(evt.getKeyCode()==KeyEvent.VK_ENTER){
            BtnCariActionPerformed(null);
        }else if(evt.getKeyCode()==KeyEvent.VK_PAGE_DOWN){
            BtnCari.requestFocus();
        }else if(evt.getKeyCode()==KeyEvent.VK_PAGE_UP){
            BtnKeluar.requestFocus();
        }
    }//GEN-LAST:event_TCariKeyPressed

    private void BtnCariActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnCariActionPerformed
        runBackground(() ->tampil());
    }//GEN-LAST:event_BtnCariActionPerformed

    private void BtnCariKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnCariKeyPressed
        if(evt.getKeyCode()==KeyEvent.VK_SPACE){
            BtnCariActionPerformed(null);
        }else{
            Valid.pindah(evt, TCari, BtnAll);
        }
    }//GEN-LAST:event_BtnCariKeyPressed

    private void BtnAllActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnAllActionPerformed
        TCari.setText("");
        runBackground(() ->tampil());
    }//GEN-LAST:event_BtnAllActionPerformed

    private void BtnAllKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnAllKeyPressed
        if(evt.getKeyCode()==KeyEvent.VK_SPACE){
            TCari.setText("");
            runBackground(() ->tampil());
        }else{
            Valid.pindah(evt, BtnPrint, BtnKeluar);
        }
    }//GEN-LAST:event_BtnAllKeyPressed

    private void BtnHapusActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_BtnHapusActionPerformed
        if(tbJnsPerawatan.getSelectedRow()>-1){
            Sequel.meghapus("referensi_mobilejkn_bpjs_batal","nobooking",tabMode.getValueAt(tbJnsPerawatan.convertRowIndexToModel(tbJnsPerawatan.getSelectedRow()),7).toString());
            runBackground(() ->tampil());
        }else{
            JOptionPane.showMessageDialog(null,"Silahkan pilih data yang mau dihapus..!!!");
            tbJnsPerawatan.requestFocus();
        }
    }//GEN-LAST:event_BtnHapusActionPerformed

    private void BtnHapusKeyPressed(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_BtnHapusKeyPressed
        if(evt.getKeyCode()==KeyEvent.VK_SPACE){
            BtnHapusActionPerformed(null);
        }else{
            Valid.pindah(evt, BtnCari, BtnPrint);
        }
    }//GEN-LAST:event_BtnHapusKeyPressed

    private void formWindowOpened(java.awt.event.WindowEvent evt) {//GEN-FIRST:event_formWindowOpened
        if(koneksiDB.CARICEPAT().equals("aktif")){
            TCari.getDocument().addDocumentListener(new javax.swing.event.DocumentListener(){
                @Override
                public void insertUpdate(DocumentEvent e) {
                    if(TCari.getText().length()>2){
                        runBackground(() ->tampil());
                    }
                }
                @Override
                public void removeUpdate(DocumentEvent e) {
                    if(TCari.getText().length()>2){
                        runBackground(() ->tampil());
                    }
                }
                @Override
                public void changedUpdate(DocumentEvent e) {
                    if(TCari.getText().length()>2){
                        runBackground(() ->tampil());
                    }
                }
            });
        }
    }//GEN-LAST:event_formWindowOpened

    private void ppKirimUlangBatalAntreanSmcActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppKirimUlangBatalAntreanSmcActionPerformed
        kirimTerpilihSmc(false);
    }//GEN-LAST:event_ppKirimUlangBatalAntreanSmcActionPerformed

    private void ppKirimTaskID99SmcActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ppKirimTaskID99SmcActionPerformed
        kirimTerpilihSmc(true);
    }//GEN-LAST:event_ppKirimTaskID99SmcActionPerformed

    /**
    * @param args the command line arguments
    */
    public static void main(String args[]) {
        java.awt.EventQueue.invokeLater(() -> {
            MobileJKNPembatalanPendaftaran dialog = new MobileJKNPembatalanPendaftaran(new javax.swing.JFrame(), true);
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
    private widget.editorpane LoadHTML;
    private widget.Button BtnAll;
    private widget.Button BtnCari;
    private widget.Button BtnHapus;
    private widget.Button BtnKeluar;
    private widget.Button BtnPrint;
    private widget.Tanggal DTPCari1;
    private widget.Tanggal DTPCari2;
    private widget.Label LCount;
    private widget.ScrollPane Scroll;
    private widget.TextBox TCari;
    private widget.InternalFrame internalFrame1;
    private widget.Label jLabel19;
    private widget.Label jLabel21;
    private widget.Label jLabel6;
    private widget.Label jLabel7;
    private widget.PopupMenu jPopupMenu1;
    private widget.panelisi panelGlass9;
    private widget.MenuItem ppKirimTaskID99Smc;
    private widget.MenuItem ppKirimUlangBatalAntreanSmc;
    private widget.Table tbJnsPerawatan;
    // End of variables declaration//GEN-END:variables

    private void tampil() {
        Valid.tabelKosong(tabMode);
        try{
            ps=koneksi.prepareStatement(
                   "SELECT referensi_mobilejkn_bpjs_batal.no_rkm_medis,pasien.nm_pasien,referensi_mobilejkn_bpjs_batal.no_rawat_batal,"+
                   "referensi_mobilejkn_bpjs_batal.nomorreferensi,referensi_mobilejkn_bpjs_batal.tanggalbatal,referensi_mobilejkn_bpjs_batal.keterangan, "+
                   "referensi_mobilejkn_bpjs_batal.statuskirim,referensi_mobilejkn_bpjs_batal.nobooking FROM referensi_mobilejkn_bpjs_batal INNER JOIN pasien ON referensi_mobilejkn_bpjs_batal.no_rkm_medis=pasien.no_rkm_medis "+
                   "WHERE referensi_mobilejkn_bpjs_batal.tanggalbatal BETWEEN ? AND ? "+(TCari.getText().equals("")?"":
                   "AND (referensi_mobilejkn_bpjs_batal.no_rkm_medis LIKE ? OR pasien.nm_pasien LIKE ? OR referensi_mobilejkn_bpjs_batal.no_rawat_batal LIKE ? OR "+
                   "referensi_mobilejkn_bpjs_batal.nomorreferensi LIKE ? OR referensi_mobilejkn_bpjs_batal.keterangan LIKE ?) ")+
                   "ORDER BY referensi_mobilejkn_bpjs_batal.tanggalbatal");
            try {
                ps.setString(1,Valid.SetTgl(DTPCari1.getSelectedItem().toString())+" 00:00:00.000");
                ps.setString(2,Valid.SetTgl(DTPCari2.getSelectedItem().toString())+" 23:59:59.999");
                if(!TCari.getText().trim().equals("")){
                    ps.setString(3,"%"+TCari.getText()+"%");
                    ps.setString(4,"%"+TCari.getText()+"%");
                    ps.setString(5,"%"+TCari.getText()+"%");
                    ps.setString(6,"%"+TCari.getText()+"%");
                    ps.setString(7,"%"+TCari.getText()+"%");
                }

                rs=ps.executeQuery();
                while(rs.next()){
                    tabMode.addRow(new Object[]{
                        rs.getString("no_rkm_medis"),rs.getString("nm_pasien"),rs.getString("no_rawat_batal"),
                        rs.getString("nomorreferensi"),rs.getString("tanggalbatal"),rs.getString("keterangan"),
                        rs.getString("statuskirim"),rs.getString("nobooking"),false
                    });
                }
            } catch (Exception e) {
                System.out.println("Notif : "+e);
            } finally{
                if(rs!=null){
                    rs.close();
                }
                if(ps!=null){
                    ps.close();
                }
            }
        }catch(Exception e){
            System.out.println("Notifikasi : "+e);
        }
        LCount.setText(""+tabMode.getRowCount());
    }

    private void kirimTerpilihSmc(boolean taskID99) {
        if (ceksukses) {
            JOptionPane.showMessageDialog(null, "Proses loading data belum selesai, silahkan tunggu hingga proses loading selesai...!!!!");

            return;
        }

        ArrayList<Object[]> selectedRows = new ArrayList<>();
        for (int i = 0; i < tbJnsPerawatan.getRowCount(); i++) {
            int row = tbJnsPerawatan.convertRowIndexToModel(i);
            if (Boolean.TRUE.equals(tabMode.getValueAt(row, 8))) {
                selectedRows.add(new Object[] {
                    row, tabMode.getValueAt(row, 2), tabMode.getValueAt(row, 4), tabMode.getValueAt(row, 5), tabMode.getValueAt(row, 6), tabMode.getValueAt(row, 7)
                });
            }
        }

        if (selectedRows.isEmpty()) {
            JOptionPane.showMessageDialog(null, "Silahkan pilih data yang mau dikirim..!!!");
            tbJnsPerawatan.requestFocus();

            return;
        }

        String proses = taskID99 ? "task ID 99" : "batal antrian";
        String judulProses = taskID99 ? "Mengirim task ID 99" : "Mengirim ulang antrian batal";

        JProgressBar progressBar = new JProgressBar(0, selectedRows.size());
        progressBar.setStringPainted(true);

        JButton batal = new JButton("Batal");
        JLabel judul = new JLabel(judulProses + " 99991231999999...");

        JDialog popup = new JOptionPane(new Object[] {judul, progressBar}, JOptionPane.PLAIN_MESSAGE, JOptionPane.DEFAULT_OPTION, null, new Object[] {batal}).createDialog(null, judulProses + "...");
        popup.setDefaultCloseOperation(JDialog.DO_NOTHING_ON_CLOSE);
        popup.setModal(true);

        SwingWorker<Void, Void> worker = new SwingWorker<>() {
            private boolean gagal = false;

            @Override
            protected Void doInBackground() throws Exception {
                String kodebooking = "";
                int progress = 0;
                int suksesRow = -1;
                firePropertyChange("setJudul", null, "");
                firePropertyChange("kirimProgress", null, progress);

                for (Object[] row : selectedRows) {
                    if (isCancelled()) return null;

                    firePropertyChange("setJudul", kodebooking, (String) row[5]);

                    Integer in = (Integer) row[0];
                    String norawat = (String) row[1];
                    String tanggalbatal = (String) row[2];
                    String keterangan = (String) row[3];
                    String statuskirim = (String) row[4];
                    kodebooking = (String) row[5];

                    try {
                        if ("Sudah".equals(statuskirim) && !taskID99) {
                            continue;
                        }

                        if (taskID99 ? kirimTaskID99Smc(norawat, kodebooking) : kirimBatalAntreanSmc(norawat, kodebooking, keterangan, tanggalbatal)) {
                            firePropertyChange("rowSuksesUpdate", suksesRow, in);
                            suksesRow = in;
                        } else {
                            gagal = true;
                        }
                    } finally {
                        firePropertyChange("kirimProgress", progress, ++progress);
                    }
                }

                return null;
            }

            @Override
            protected void done() {
                popup.dispose();
                try {
                    get();

                    String pesan = "Proses kirim selesai";

                    if (gagal) {
                        pesan += ", namun ada beberapa kode booking gagal dikirim\nsebagai " + (taskID99
                            ? "task ID 99 karena tanggal registrasi melewati 7 hari"
                            : "batal antrean, silahkan coba lagi dengan mengirim task ID 99");
                    }

                    JOptionPane.showMessageDialog(null, pesan + "..!!");
                } catch (CancellationException e) {
                    JOptionPane.showMessageDialog(null, "Proses dihentikan oleh user..!!");
                } catch (Exception e) {
                    System.out.println("Notif : " + e);
                    JOptionPane.showMessageDialog(null, "Terjadi kesalahan pada saat mengirim " + proses + "\nProses dibatalkan..!!", "Gagal", JOptionPane.ERROR_MESSAGE);
                }
            }
        };

        worker.addPropertyChangeListener(e -> {
            if ("setJudul".equals(e.getPropertyName())) {
                judul.setText(judulProses + " " + e.getNewValue() + "...");
            }

            if ("kirimProgress".equals(e.getPropertyName())) {
                progressBar.setValue((Integer) e.getNewValue());
            }

            if ("rowSuksesUpdate".equals(e.getPropertyName())) {
                int row = (Integer) e.getNewValue();
                tabMode.setValueAt("Sudah", row, tabMode.findColumn("Status Kirim"));
                tabMode.setValueAt(false, row, tabMode.findColumn("P"));
            }

            if ("rowKedaluwarsa".equals(e.getPropertyName())) {
                tabMode.setValueAt(false, (Integer) e.getNewValue(), tabMode.findColumn("P"));
            }
        });

        popup.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosing(WindowEvent e) {
                if (JOptionPane.showConfirmDialog(null, "Stop kirim " + proses + "?", "Konfirmasi", JOptionPane.YES_NO_OPTION) == JOptionPane.YES_OPTION) {
                    worker.cancel(false);
                }
            }
        });

        batal.addActionListener(e -> {
            if (JOptionPane.showConfirmDialog(null, "Stop kirim " + proses + "?", "Konfirmasi", JOptionPane.YES_NO_OPTION) == JOptionPane.YES_OPTION) {
                worker.cancel(false);
            }
        });

        worker.execute();
        popup.setVisible(true);
    }

    private boolean kirimBatalAntreanSmc(String norawat, String kodebooking, String keterangan, String tanggalbatal) {
        String requestJson = "";
        try {
            requestJson = mapperSmc.writeValueAsString(mapperSmc.createObjectNode()
                .put("kodebooking", kodebooking)
                .put("keterangan", null == keterangan ? "" : keterangan));

            JsonNode root = kirimSmc("/antrean/batal", requestJson);
            JsonNode metadata = root.path("metadata");

            Sequel.logTaskid(norawat, kodebooking, "MobileJKN", "batalantrean", requestJson, metadata.path("code").asText(), metadata.path("message").asText(), root.toString(), tanggalbatal);

            if ("200".equals(metadata.path("code").asText())) {
                Sequel.mengupdatetfSmc("referensi_mobilejkn_bpjs_batal", "statuskirim = 'Sudah'", "nobooking = ?", kodebooking);

                return true;
            }
        } catch (HttpClientErrorException e) {
            System.out.println("Notif : " + e);
            Sequel.logTaskid(norawat, kodebooking, "MobileJKN", "batalantrean", requestJson, e.getStatusCode().toString(), e.getMessage(), e.getResponseBodyAsString(), tanggalbatal);
        } catch (HttpServerErrorException e) {
            System.out.println("Notif : " + e);
            Sequel.logTaskid(norawat, kodebooking, "MobileJKN", "batalantrean", requestJson, e.getStatusCode().toString(), e.getMessage(), "", tanggalbatal);
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }

        return false;
    }

    private boolean kirimTaskID99Smc(String norawat, String kodebooking) {
        if (norawat == null || norawat.isBlank()) {
            return false;
        }

        if (Sequel.cariExistsSmc("select * from referensi_mobilejkn_bpjs_taskid where no_rawat = ? and taskid = '99'", norawat)) {
            Sequel.mengupdatetfSmc("referensi_mobilejkn_bpjs_batal", "statuskirim = 'Sudah'", "nobooking = ?", kodebooking);

            return true;
        }

        Timestamp timestamp = Sequel.cariTimestampSmc("select timestamp(reg_periksa.tgl_registrasi, '23:59:59') as waktu from reg_periksa where reg_periksa.no_rawat = ? and reg_periksa.stts = 'Batal'", norawat);
        if (null == timestamp) {
            return false;
        }

        String waktu = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(timestamp);
        if (!Sequel.menyimpantfSmc("referensi_mobilejkn_bpjs_taskid", null, norawat, "99", waktu)) {
            return false;
        }

        String requestJson = "";
        boolean sukses = false;
        try {
            requestJson = mapperSmc.writeValueAsString(mapperSmc.createObjectNode()
                .put("kodebooking", kodebooking)
                .put("taskid", "99")
                .put("waktu", timestamp.getTime()));

            JsonNode root = kirimSmc("/antrean/updatewaktu", requestJson);
            JsonNode metadata = root.path("metadata");

            Sequel.logTaskid(norawat, kodebooking, "MobileJKN", "99", requestJson, metadata.path("code").asText(), metadata.path("message").asText(), root.toString(), waktu);

            if ("200".equals(metadata.path("code").asText())) {
                sukses = true;
                Sequel.mengupdatetfSmc("referensi_mobilejkn_bpjs_batal", "statuskirim = 'Sudah'", "nobooking = ?", kodebooking);
                Sequel.mengupdatetfSmc("referensi_mobilejkn_bpjs", "status = 'Batal'", "nobooking = ?", kodebooking);
            }
        } catch (HttpClientErrorException e) {
            System.out.println("Notif : " + e);
            Sequel.logTaskid(norawat, kodebooking, "MobileJKN", "99", requestJson, e.getStatusCode().toString(), e.getMessage(), e.getResponseBodyAsString(), waktu);
        } catch (HttpServerErrorException e) {
            System.out.println("Notif : " + e);
            Sequel.logTaskid(norawat, kodebooking, "MobileJKN", "99", requestJson, e.getStatusCode().toString(), e.getMessage(), "", waktu);
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }

        if (!sukses) {
            Sequel.menghapusSmc("referensi_mobilejkn_bpjs_taskid", "taskid = '99' and no_rawat = ?", norawat);
        }

        return sukses;
    }

    private JsonNode kirimSmc(String endpoint, String requestJson) throws Exception {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.add("x-cons-id", koneksiDB.CONSIDAPIMOBILEJKN());
        String utc = String.valueOf(apiSmc.GetUTCdatetimeAsString());
        headers.add("x-timestamp", utc);
        headers.add("x-signature", apiSmc.getHmac(utc));
        headers.add("user_key", koneksiDB.USERKEYAPIMOBILEJKN());

        return mapperSmc.readTree(apiSmc.getRest().exchange(koneksiDB.URLAPIMOBILEJKN() + endpoint, HttpMethod.POST, new HttpEntity<>(requestJson, headers), String.class).getBody());
    }

    private void runBackground(Runnable task) {
        if (ceksukses) return;
        if (executor.isShutdown() || executor.isTerminated()) return;
        if (!isDisplayable()) return;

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
