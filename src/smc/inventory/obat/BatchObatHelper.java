package smc.inventory.obat;

import fungsi.koneksiDB;
import fungsi.sekuel;
import fungsi.validasi;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import javax.swing.JOptionPane;
import javax.swing.JTable;
import javax.swing.table.TableModel;

/**
 * Aturan bersama untuk obat/BHP yang dikelola dengan no. batch. Barang yang ada di satu_sehat_mapping_vaksin hanya boleh
 * diproses di aplikasi dengan AKTIFKANBATCHOBAT=yes, dan barang lain hanya di aplikasi dengan AKTIFKANBATCHOBAT=no.
 * Selama mapping vaksin masih kosong, pemisahan ini tidak berlaku. Pemeriksaan berhenti di barang pertama yang bermasalah,
 * dan mapping vaksin yang gagal dibaca dianggap tidak lolos.
 */
public final class BatchObatHelper {
    public static final String BELUM_KADALUARSA = " and data_batch.tgl_kadaluarsa>=current_date() ";
    public static final String URUTAN_BATCH = " order by data_batch.tgl_kadaluarsa,gudangbarang.stok desc ";
    public static final String BATCH_TERPILIH = " and (gudangbarang.no_batch,gudangbarang.no_faktur)=(select batchpilih.no_batch,batchpilih.no_faktur from data_batch batchpilih inner join gudangbarang stokpilih on stokpilih.kode_brng=batchpilih.kode_brng "
        + "and stokpilih.no_batch=batchpilih.no_batch and stokpilih.no_faktur=batchpilih.no_faktur where stokpilih.kd_bangsal=gudangbarang.kd_bangsal and batchpilih.kode_brng=gudangbarang.kode_brng and stokpilih.stok>0 "
        + "and batchpilih.no_batch<>'' and batchpilih.no_faktur<>'' and batchpilih.tgl_kadaluarsa>=current_date() order by batchpilih.tgl_kadaluarsa,stokpilih.stok desc limit 1) ";
    public static final String STOK_RESEP = "(select stokresep.kode_brng,stokresep.kd_bangsal,sum(stokresep.stok) as stok from gudangbarang stokresep left join satu_sehat_mapping_vaksin on satu_sehat_mapping_vaksin.kode_brng=stokresep.kode_brng "
        + "where (satu_sehat_mapping_vaksin.kode_brng is null and stokresep.no_batch='' and stokresep.no_faktur='') or (satu_sehat_mapping_vaksin.kode_brng is not null and exists(select 1 from data_batch where data_batch.no_batch=stokresep.no_batch "
        + "and data_batch.kode_brng=stokresep.kode_brng and data_batch.no_faktur=stokresep.no_faktur and data_batch.no_batch<>'' and data_batch.no_faktur<>'' " + BELUM_KADALUARSA + ")) group by stokresep.kode_brng,stokresep.kd_bangsal) as gudangbarang ";

    private static final String KOLOM_MARGIN = "ralan, kelas1, kelas2, kelas3, utama, vip, vvip, beliluar, jualbebas, karyawan";
    private static final int JUMLAH_KOLOM_MARGIN = 10;
    private static final int KOLOM_JUMLAH_PENERIMAAN = 0;
    private static final int KOLOM_KODE_PENERIMAAN = 2;

    private BatchObatHelper() {}

    public static PreparedStatement cariBatch(String aktifkanbatch, boolean bolehKadaluarsa, String noBatch, String kodeBarang, String kodeBangsal) throws SQLException {
        final Connection koneksi = koneksiDB.condb();
        final PreparedStatement ps;
        if ("yes".equals(aktifkanbatch)) {
            ps = koneksi.prepareStatement("select data_batch.* from data_batch inner join gudangbarang on gudangbarang.kode_brng=data_batch.kode_brng and gudangbarang.no_batch=data_batch.no_batch and gudangbarang.no_faktur=data_batch.no_faktur "
                + "where data_batch.no_batch=? and data_batch.kode_brng=? and data_batch.no_faktur<>'' and gudangbarang.kd_bangsal=? and gudangbarang.stok>0" + (bolehKadaluarsa ? "" : BELUM_KADALUARSA) + URUTAN_BATCH + "limit 1");
            ps.setString(3, kodeBangsal);
        } else {
            ps = koneksi.prepareStatement("select * from data_batch where data_batch.no_batch=? and data_batch.kode_brng=? and data_batch.sisa>0 order by data_batch.tgl_kadaluarsa limit 1");
        }
        ps.setString(1, noBatch);
        ps.setString(2, kodeBarang);
        return ps;
    }

    public static PreparedStatement cariBatchOpname(String aktifkanbatch, String noBatch, String kodeBarang, String kodeBangsal) throws SQLException {
        if (!"yes".equals(aktifkanbatch)) {
            return cariBatch(aktifkanbatch, true, noBatch, kodeBarang, kodeBangsal);
        }
        final PreparedStatement ps = koneksiDB.condb().prepareStatement("select data_batch.* from data_batch left join gudangbarang on gudangbarang.kode_brng=data_batch.kode_brng and gudangbarang.no_batch=data_batch.no_batch "
            + "and gudangbarang.no_faktur=data_batch.no_faktur and gudangbarang.kd_bangsal=? where data_batch.no_batch=? and data_batch.kode_brng=? and data_batch.no_faktur<>'' "
            + "order by if(ifnull(gudangbarang.stok,0)>0,0,1),data_batch.tgl_kadaluarsa limit 1");
        ps.setString(1, kodeBangsal);
        ps.setString(2, noBatch);
        ps.setString(3, kodeBarang);
        return ps;
    }

    public static void infoBatchTidakDitemukan(boolean bolehKadaluarsa, String noBatch, String kodeBarang, String kodeBangsal) {
        final sekuel Sequel = new sekuel();
        final String alasan;
        if (!Sequel.cariExistsSmc("select 1 from data_batch where data_batch.no_batch=? and data_batch.kode_brng=?", noBatch, kodeBarang)) {
            alasan = "belum terdaftar untuk barang ini";
        } else if (!bolehKadaluarsa && Sequel.cariExistsSmc("select 1 from data_batch inner join gudangbarang on gudangbarang.kode_brng=data_batch.kode_brng and gudangbarang.no_batch=data_batch.no_batch and gudangbarang.no_faktur=data_batch.no_faktur "
            + "where data_batch.no_batch=? and data_batch.kode_brng=? and gudangbarang.kd_bangsal=? and gudangbarang.stok>0", noBatch, kodeBarang, kodeBangsal)) {
            alasan = "sudah kadaluarsa";
        } else {
            alasan = "tidak punya stok di lokasi ini";
        }
        JOptionPane.showMessageDialog(null, "Maaf, no. batch " + noBatch + " " + alasan + "..!!");
    }

    public static boolean bolehDiproses(String aktifkanbatch, TableModel model, int kolomJumlah, int kolomKode) {
        final Set<String> vaksin = kodeVaksin();
        if (null == vaksin) {
            return false;
        }
        for (int baris = 0; baris < model.getRowCount(); baris++) {
            if (angka(model.getValueAt(baris, kolomJumlah)) > 0 && !sesuaiAplikasi(aktifkanbatch, vaksin, teks(model.getValueAt(baris, kolomKode)))) {
                return false;
            }
        }
        return true;
    }

    public static boolean bolehDiproses(String aktifkanbatch, TableModel model, int kolomJumlah, int kolomKode, int kolomBatch, int kolomFaktur) {
        return bolehDiproses(aktifkanbatch, model, kolomJumlah, kolomKode) && batchLengkap(aktifkanbatch, model, kolomJumlah, kolomKode, kolomBatch, kolomFaktur);
    }

    public static boolean barangBolehDiproses(String aktifkanbatch, String kodeBarang, String noBatch, String noFaktur) {
        final Set<String> vaksin = kodeVaksin();
        if (null == vaksin || !sesuaiAplikasi(aktifkanbatch, vaksin, kodeBarang)) {
            return false;
        }
        if ("yes".equals(aktifkanbatch) && !terdaftar(new sekuel(), kodeBarang, noBatch, noFaktur)) {
            pesanBatchTidakTerdaftar();
            return false;
        }
        return true;
    }

    public static boolean batchLengkap(String aktifkanbatch, TableModel model, int kolomJumlah, int kolomKode, int kolomBatch, int kolomFaktur) {
        if (!"yes".equals(aktifkanbatch)) {
            return true;
        }
        final sekuel Sequel = new sekuel();
        for (int baris = 0; baris < model.getRowCount(); baris++) {
            if (angka(model.getValueAt(baris, kolomJumlah)) > 0 && !terdaftar(Sequel, teks(model.getValueAt(baris, kolomKode)), teks(model.getValueAt(baris, kolomBatch)), teks(model.getValueAt(baris, kolomFaktur)))) {
                pesanBatchTidakTerdaftar();
                return false;
            }
        }
        return true;
    }

    public static boolean resepTidakCampuran(Collection<String> obat, Collection<String> obatRacikan) {
        final Set<String> vaksin = kodeVaksin();
        if (null == vaksin) {
            return false;
        }
        if (obatRacikan.stream().anyMatch(vaksin::contains)) {
            JOptionPane.showMessageDialog(null, "Maaf, vaksin tidak bisa dimasukkan ke dalam obat racikan..!!");
            return false;
        }
        final long jumlahVaksin = obat.stream().filter(vaksin::contains).count();
        if (jumlahVaksin > 0 && (jumlahVaksin < obat.size() || !obatRacikan.isEmpty())) {
            JOptionPane.showMessageDialog(null, "Maaf, vaksin harus diresepkan terpisah dari obat lain..!!\nSilahkan buat resep tersendiri untuk vaksin.");
            return false;
        }
        return true;
    }

    public static List<String> kodeTerisi(TableModel model, int kolomJumlah, int kolomKode) {
        final List<String> kode = new ArrayList<>();
        for (int baris = 0; baris < model.getRowCount(); baris++) {
            if (angka(model.getValueAt(baris, kolomJumlah)) > 0) {
                kode.add(teks(model.getValueAt(baris, kolomKode)));
            }
        }
        return kode;
    }

    public static boolean bolehDibatalkan(String aktifkanbatch, String posisi, String nomor, String kodeBarang, String noBatch, String noFaktur) {
        if (sesuaiRiwayat(aktifkanbatch, posisi, nomor, kodeBarang, noBatch, noFaktur)) {
            return true;
        }
        pesanBatal(aktifkanbatch);
        return false;
    }

    public static boolean dokumenBolehDibatalkan(String aktifkanbatch, String posisi, String nomor, String tabelDetail, String kolomNomor, String kolomFaktur) {
        try (PreparedStatement ps = koneksiDB.condb().prepareStatement("select kode_brng,no_batch," + kolomFaktur + " from " + tabelDetail + " where " + kolomNomor + "=? and no_batch<>''")) {
            ps.setString(1, nomor);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    if (!sesuaiRiwayat(aktifkanbatch, posisi, nomor, rs.getString(1), rs.getString(2), rs.getString(3))) {
                        pesanBatal(aktifkanbatch);
                        return false;
                    }
                }
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
            JOptionPane.showMessageDialog(null, "Maaf, riwayat no. batch gagal diperiksa. Silahkan coba lagi..!!");
            return false;
        }
        return true;
    }

    public static boolean penerimaanLengkap(String aktifkanbatch, TableModel model, int kolomKode, int kolomBatch, int kolomKadaluarsa, String noFaktur, boolean fakturBaru) {
        if (!"yes".equals(aktifkanbatch)) {
            return true;
        }
        final sekuel Sequel = new sekuel();
        final Set<String> batch = new HashSet<>();
        for (int baris = 0; baris < model.getRowCount(); baris++) {
            if (angka(model.getValueAt(baris, KOLOM_JUMLAH_PENERIMAAN)) <= 0) {
                continue;
            }
            final String kode = teks(model.getValueAt(baris, kolomKode)), noBatch = teks(model.getValueAt(baris, kolomBatch));
            final LocalDate kadaluarsa = tanggal(teks(model.getValueAt(baris, kolomKadaluarsa)));
            final String masalah;
            if (noBatch.length() > 20) {
                masalah = "ada no. batch yang lebih dari 20 karakter";
            } else if (null == kadaluarsa) {
                masalah = "ada tanggal kadaluarsa yang belum diisi dengan benar (dd-mm-yyyy)";
            } else if (kadaluarsa.isBefore(LocalDate.now())) {
                masalah = "ada tanggal kadaluarsa yang sudah lewat";
            } else if (!batch.add((kode + "|" + noBatch).toLowerCase())) {
                masalah = "ada no. batch yang diisi lebih dari satu kali untuk barang yang sama";
            } else if (fakturBaru && terdaftar(Sequel, kode, noBatch, noFaktur)) {
                masalah = "ada no. batch yang sudah terdaftar di faktur ini";
            } else {
                continue;
            }
            JOptionPane.showMessageDialog(null, "Maaf, " + masalah + "..!!");
            return false;
        }
        return true;
    }

    public static boolean terapkanMargin(JTable tabel, int kolomBatch, int baris, String pengaturanHarga, double harga) {
        final double[] margin = cariMargin(pengaturanHarga, tabel.getValueAt(baris, KOLOM_KODE_PENERIMAAN).toString());
        if (null == margin) {
            return tabel.getValueAt(baris, kolomBatch).toString().isEmpty();
        }
        final validasi Valid = new validasi();
        for (int i = 0; i < JUMLAH_KOLOM_MARGIN; i++) {
            tabel.setValueAt(Valid.roundUp(harga + (harga * (margin[i] / 100)), 100), baris, kolomBatch + 1 + i);
        }
        return true;
    }

    public static boolean marginLengkap(JTable tabel, int kolomBatch, String pengaturanHarga) {
        for (int i = 0; i < tabel.getRowCount(); i++) {
            if (angka(tabel.getValueAt(i, KOLOM_JUMLAH_PENERIMAAN)) > 0 && !tabel.getValueAt(i, kolomBatch).toString().isEmpty() && null == cariMargin(pengaturanHarga, tabel.getValueAt(i, KOLOM_KODE_PENERIMAAN).toString())) {
                JOptionPane.showMessageDialog(null, "Maaf, ada obat/alkes/bhp yang margin harga jualnya belum diatur..!!");
                return false;
            }
        }
        return true;
    }

    public static boolean terdaftar(sekuel Sequel, String kodeBarang, String noBatch, String noFaktur) {
        return !noBatch.isBlank() && !noFaktur.isBlank()
            && Sequel.cariExistsSmc("select 1 from data_batch where data_batch.no_batch=? and data_batch.kode_brng=? and data_batch.no_faktur=?", noBatch, kodeBarang, noFaktur);
    }

    public static boolean masihAdaStok(sekuel Sequel, String kodeBarang, String noBatch, String noFaktur) {
        return !noBatch.isBlank() && Sequel.cariExistsSmc("select 1 from gudangbarang where gudangbarang.kode_brng=? and gudangbarang.no_batch=? and gudangbarang.no_faktur=? and gudangbarang.stok<>0", kodeBarang, noBatch, noFaktur);
    }

    public static void sesuaikanSisa(sekuel Sequel, String kodeBarang, String noBatch, String noFaktur) {
        Sequel.mengupdatetfIgnoreSmc("data_batch", "sisa=(select ifnull(sum(gudangbarang.stok),0) from gudangbarang where gudangbarang.kode_brng=data_batch.kode_brng and gudangbarang.no_batch=data_batch.no_batch and gudangbarang.no_faktur=data_batch.no_faktur)",
            "no_batch=? and kode_brng=? and no_faktur=?", noBatch, kodeBarang, noFaktur);
    }

    private static Set<String> kodeVaksin() {
        final Set<String> kode = new HashSet<>();
        try (PreparedStatement ps = koneksiDB.condb().prepareStatement("select satu_sehat_mapping_vaksin.kode_brng from satu_sehat_mapping_vaksin"); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                kode.add(rs.getString(1));
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
            JOptionPane.showMessageDialog(null, "Maaf, mapping vaksin gagal diperiksa. Silahkan coba lagi..!!");
            return null;
        }
        return kode;
    }

    private static boolean sesuaiAplikasi(String aktifkanbatch, Set<String> vaksin, String kodeBarang) {
        final boolean aktif = "yes".equals(aktifkanbatch);
        if (vaksin.isEmpty() || aktif == vaksin.contains(kodeBarang)) {
            return true;
        }
        JOptionPane.showMessageDialog(null, aktif
            ? "Maaf, ada barang yang belum dimapping sebagai vaksin, sehingga tidak bisa diproses di aplikasi dengan no. batch aktif..!!"
            : "Maaf, vaksin hanya bisa diproses di aplikasi dengan no. batch aktif..!!");
        return false;
    }

    private static double[] cariMargin(String pengaturanHarga, String kodeBarang) {
        final String sql;
        switch (pengaturanHarga) {
            case "Umum":
                sql = "select " + KOLOM_MARGIN + " from setpenjualanumum";
                break;
            case "Per Jenis":
                sql = "select " + KOLOM_MARGIN + " from setpenjualan where kdjns = (select databarang.kdjns from databarang where databarang.kode_brng = ?)";
                break;
            case "Per Barang":
                sql = "select " + KOLOM_MARGIN + " from setpenjualanperbarang where kode_brng = ?";
                break;
            default:
                return null;
        }
        try (PreparedStatement ps = koneksiDB.condb().prepareStatement(sql)) {
            if (!"Umum".equals(pengaturanHarga)) {
                ps.setString(1, kodeBarang);
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    final double[] margin = new double[JUMLAH_KOLOM_MARGIN];
                    for (int i = 0; i < JUMLAH_KOLOM_MARGIN; i++) {
                        margin[i] = rs.getDouble(i + 1);
                    }
                    return margin;
                }
            }
        } catch (SQLException e) {
            System.out.println("Notif : " + e);
        }
        return null;
    }

    private static LocalDate tanggal(String nilai) {
        try {
            final String[] bagian = nilai.split("-");
            return LocalDate.of(Integer.parseInt(bagian[2]), Integer.parseInt(bagian[1]), Integer.parseInt(bagian[0]));
        } catch (RuntimeException e) {
            return null;
        }
    }

    public static double angka(Object nilai) {
        try {
            return Double.parseDouble(teks(nilai));
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    public static String teks(Object nilai) {
        return null == nilai ? "" : nilai.toString().trim();
    }

    private static boolean sesuaiRiwayat(String aktifkanbatch, String posisi, String nomor, String kodeBarang, String noBatch, String noFaktur) {
        if (noBatch.isBlank()) {
            return true;
        }
        final boolean denganBatch = adaRiwayat(posisi, nomor, kodeBarang, noBatch, noFaktur), tanpaBatch = adaRiwayat(posisi, nomor, kodeBarang, "", "");
        return denganBatch == tanpaBatch || "yes".equals(aktifkanbatch) == denganBatch;
    }

    private static boolean adaRiwayat(String posisi, String nomor, String kodeBarang, String noBatch, String noFaktur) {
        return new sekuel().cariExistsSmc("select 1 from riwayat_barang_medis where riwayat_barang_medis.kode_brng=? and riwayat_barang_medis.posisi=? and riwayat_barang_medis.status='Simpan' and riwayat_barang_medis.no_batch=? "
            + "and riwayat_barang_medis.no_faktur=? and (riwayat_barang_medis.keterangan like concat(?,' %') or riwayat_barang_medis.keterangan like concat(?,', %'))", kodeBarang, posisi, noBatch, noFaktur, nomor, nomor);
    }

    private static void pesanBatchTidakTerdaftar() {
        JOptionPane.showMessageDialog(null, "Maaf, ada no. batch atau no. faktur yang masih kosong atau belum terdaftar..!!");
    }

    private static void pesanBatal(String aktifkanbatch) {
        JOptionPane.showMessageDialog(null, "yes".equals(aktifkanbatch)
            ? "Maaf, transaksi ini disimpan tanpa no. batch, silahkan batalkan di aplikasi tanpa no. batch..!!"
            : "Maaf, transaksi ini disimpan dengan no. batch, silahkan batalkan di aplikasi dengan no. batch aktif..!!");
    }
}
