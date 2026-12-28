package smc.inventory.obat;

import fungsi.koneksiDB;
import fungsi.sekuel;
import fungsi.validasi;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import javax.swing.JOptionPane;
import javax.swing.JTable;
import javax.swing.table.TableModel;

public final class BatchObat {
    private static final String KOLOM_MARGIN = "ralan, kelas1, kelas2, kelas3, utama, vip, vvip, beliluar, jualbebas, karyawan";
    private static final int JUMLAH_KOLOM_MARGIN = 10;
    private static final int KOLOM_JUMLAH_PENERIMAAN = 0;
    private static final int KOLOM_KODE_PENERIMAAN = 2;

    private static final boolean AKTIFKANBATCHOBAT = "yes".equals(koneksiDB.AKTIFKANBATCHOBAT());
    private final Connection koneksi = koneksiDB.condb();
    private final sekuel Sequel = new sekuel();
    private final validasi Valid = new validasi();

    public PreparedStatement cariBatch(String kodeBarang, String noBatch, String kodeBangsal, String tanggalTransaksi, boolean bolehKadaluarsa) throws SQLException {
        final PreparedStatement ps;

        if (AKTIFKANBATCHOBAT) {
            ps = koneksi.prepareStatement("select data_batch.* from data_batch inner join gudangbarang on gudangbarang.kode_brng = data_batch.kode_brng and gudangbarang.no_batch = " +
                "data_batch.no_batch and gudangbarang.no_faktur = data_batch.no_faktur where data_batch.no_batch = ? and data_batch.kode_brng = ? and data_batch.no_faktur != '' and " +
                "gudangbarang.kd_bangsal = ? and gudangbarang.stok > 0 " + (bolehKadaluarsa ? "" : "and data_batch.tgl_kadaluarsa >= ? ") + "order by data_batch.tgl_kadaluarsa, gudangbarang.stok desc limit 1");
            ps.setString(3, kodeBangsal);
            if (!bolehKadaluarsa) {
                ps.setString(4, tanggalTransaksi);
            }
        } else {
            ps = koneksi.prepareStatement("select * from data_batch where data_batch.no_batch = ? and data_batch.kode_brng = ? and data_batch.sisa > 0 order by data_batch.tgl_kadaluarsa limit 1");
        }
        ps.setString(1, noBatch);
        ps.setString(2, kodeBarang);

        return ps;
    }

    public PreparedStatement cariBatchOpname(String kodeBarang, String noBatch, String kodeBangsal) throws SQLException {
        if (!AKTIFKANBATCHOBAT) {
            return cariBatch(kodeBarang, noBatch, kodeBangsal, "", true);
        }

        final PreparedStatement ps = koneksi.prepareStatement("select data_batch.* from data_batch left join gudangbarang on gudangbarang.kode_brng = data_batch.kode_brng and " +
            "gudangbarang.no_batch = data_batch.no_batch and gudangbarang.no_faktur = data_batch.no_faktur and gudangbarang.kd_bangsal = ? where data_batch.no_batch = ? and " +
            "data_batch.kode_brng = ? and data_batch.no_faktur != '' order by if(ifnull(gudangbarang.stok, 0) > 0, 0, 1), data_batch.tgl_kadaluarsa limit 1");
        ps.setString(1, kodeBangsal);
        ps.setString(2, noBatch);
        ps.setString(3, kodeBarang);

        return ps;
    }

    public boolean sudahKadaluarsa(String tanggalKadaluarsa, String tanggalTransaksi) {
        return AKTIFKANBATCHOBAT && tanggalKadaluarsa.compareTo(tanggalTransaksi) < 0;
    }

    public void infoBatchTidakDitemukan(String kodeBarang, String noBatch, String kodeBangsal) {
        final String alasan;

        if (!Sequel.cariExistsSmc("select 1 from data_batch where data_batch.no_batch=? and data_batch.kode_brng=?", noBatch, kodeBarang)) {
            alasan = "belum terdaftar untuk barang ini";
        } else if (Sequel.cariExistsSmc("select * from data_batch inner join gudangbarang on gudangbarang.kode_brng=data_batch.kode_brng and gudangbarang.no_batch=data_batch.no_batch and gudangbarang.no_faktur=data_batch.no_faktur " +
             "where data_batch.no_batch=? and data_batch.kode_brng=? and gudangbarang.kd_bangsal=? and gudangbarang.stok>0", noBatch, kodeBarang, kodeBangsal)) {
            alasan = "sudah kadaluarsa";
        } else {
            alasan = "tidak punya stok di lokasi ini";
        }

        JOptionPane.showMessageDialog(null, "Maaf, no. batch " + noBatch + " " + alasan + "..!!");
    }

    public boolean bolehDiproses(TableModel model, int kolomJumlah, int kolomKode) {
        final Set<String> vaksin = kodeVaksin();

        if (null == vaksin) {
            return false;
        }

        for (int baris = 0; baris < model.getRowCount(); baris++) {
            if (Valid.getAngkaSmc(model.getValueAt(baris, kolomJumlah)) > 0 && !sesuaiAplikasi(vaksin, teks(model.getValueAt(baris, kolomKode)))) {
                return false;
            }
        }

        return true;
    }

    public boolean bolehDiproses(String aktifkanbatch, TableModel model, int kolomJumlah, int kolomKode, int kolomBatch, int kolomFaktur) {
        return bolehDiproses(model, kolomJumlah, kolomKode) && batchLengkap(model, kolomJumlah, kolomKode, kolomBatch, kolomFaktur);
    }

    public boolean barangBolehDiproses(String aktifkanbatch, String kodeBarang, String noBatch, String noFaktur) {
        final Set<String> vaksin = kodeVaksin();

        if (null == vaksin || !sesuaiAplikasi(vaksin, kodeBarang)) {
            return false;
        }

        if ("yes".equals(aktifkanbatch) && !terdaftar(kodeBarang, noBatch, noFaktur)) {
            pesanBatchTidakTerdaftar();
            return false;
        }

        return true;
    }

    public boolean batchLengkap(TableModel model, int kolomJumlah, int kolomKode, int kolomBatch, int kolomFaktur) {
        if (!AKTIFKANBATCHOBAT) {
            return true;
        }

        for (int baris = 0; baris < model.getRowCount(); baris++) {
            if (Valid.getAngkaSmc(model.getValueAt(baris, kolomJumlah)) > 0 && !terdaftar(teks(model.getValueAt(baris, kolomKode)), teks(model.getValueAt(baris, kolomBatch)), teks(model.getValueAt(baris, kolomFaktur)))) {
                pesanBatchTidakTerdaftar();

                return false;
            }
        }

        return true;
    }

    public boolean resepTidakCampuran(Collection<String> obat, Collection<String> obatRacikan) {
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

    public List<String> kodeTerisi(TableModel model, int kolomJumlah, int kolomKode) {
        final List<String> kode = new ArrayList<>();
        for (int baris = 0; baris < model.getRowCount(); baris++) {
            if (Valid.getAngkaSmc(model.getValueAt(baris, kolomJumlah)) > 0) {
                kode.add(teks(model.getValueAt(baris, kolomKode)));
            }
        }
        return kode;
    }

    public boolean bolehDibatalkan(String posisi, String nomor, String kodeBarang, String noBatch, String noFaktur) {
        if (sesuaiRiwayat(posisi, nomor, kodeBarang, noBatch, noFaktur)) {
            return true;
        }

        pesanBatal();

        return false;
    }

    public boolean dokumenBolehDibatalkan(String posisi, String nomor, String tabelDetail, String kolomNomor, String kolomFaktur) {
        try (PreparedStatement ps = koneksi.prepareStatement("select kode_brng,no_batch," + kolomFaktur + " from " + tabelDetail + " where " + kolomNomor + "=? and no_batch<>''")) {
            ps.setString(1, nomor);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    if (!sesuaiRiwayat(posisi, nomor, rs.getString(1), rs.getString(2), rs.getString(3))) {
                        pesanBatal();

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

    public boolean penerimaanLengkap(TableModel model, int kolomKode, int kolomBatch, int kolomKadaluarsa, String tanggalTransaksi, String noFaktur, boolean fakturBaru) {
        if (!AKTIFKANBATCHOBAT) {
            return true;
        }

        final Set<String> batch = new HashSet<>();

        for (int baris = 0; baris < model.getRowCount(); baris++) {
            if (Valid.getAngkaSmc(model.getValueAt(baris, KOLOM_JUMLAH_PENERIMAAN)) <= 0) {
                continue;
            }

            final String kode = teks(model.getValueAt(baris, kolomKode)),
                noBatch = teks(model.getValueAt(baris, kolomBatch));
            final String kadaluarsa = Valid.SetTgl(teks(model.getValueAt(baris, kolomKadaluarsa)));
            final String masalah;

            if (noBatch.length() > 20) {
                masalah = "ada no. batch yang lebih dari 20 karakter";
            } else if (kadaluarsa.isEmpty() || !kadaluarsa.equals(Valid.getTglSmc(kadaluarsa, "yyyy-MM-dd"))) {
                masalah = "ada tanggal kadaluarsa yang belum diisi dengan benar (dd-mm-yyyy)";
            } else if (kadaluarsa.compareTo(tanggalTransaksi) < 0) {
                masalah = "ada tanggal kadaluarsa yang lebih awal dari tanggal transaksi";
            } else if (!batch.add((kode + "|" + noBatch).toLowerCase())) {
                masalah = "ada no. batch yang diisi lebih dari satu kali untuk barang yang sama";
            } else if (fakturBaru && terdaftar(kode, noBatch, noFaktur)) {
                masalah = "ada no. batch yang sudah terdaftar di faktur ini";
            } else {
                continue;
            }

            JOptionPane.showMessageDialog(null, "Maaf, " + masalah + "..!!");

            return false;
        }

        return true;
    }

    public boolean terapkanMargin(JTable tabel, int kolomBatch, int baris, String pengaturanHarga, double harga) {
        final double[] margin = cariMargin(pengaturanHarga, tabel.getValueAt(baris, KOLOM_KODE_PENERIMAAN).toString());

        if (null == margin) {
            return tabel.getValueAt(baris, kolomBatch).toString().isEmpty();
        }

        for (int i = 0; i < JUMLAH_KOLOM_MARGIN; i++) {
            tabel.setValueAt(Valid.roundUp(harga + (harga * (margin[i] / 100)), 100), baris, kolomBatch + 1 + i);
        }

        return true;
    }

    public boolean marginLengkap(JTable tabel, int kolomBatch, String pengaturanHarga) {
        for (int i = 0; i < tabel.getRowCount(); i++) {
            if (Valid.getAngkaSmc(tabel.getValueAt(i, KOLOM_JUMLAH_PENERIMAAN)) > 0 && !tabel.getValueAt(i, kolomBatch).toString().isEmpty() && null == cariMargin(pengaturanHarga, tabel.getValueAt(i, KOLOM_KODE_PENERIMAAN).toString())) {
                JOptionPane.showMessageDialog(null, "Maaf, ada obat/alkes/bhp yang margin harga jualnya belum diatur..!!");

                return false;
            }
        }

        return true;
    }

    public boolean terdaftar(String kodeBarang, String noBatch, String noFaktur) {
        return !noBatch.isBlank() && !noFaktur.isBlank() &&
             Sequel.cariExistsSmc("select 1 from data_batch where data_batch.no_batch=? and data_batch.kode_brng=? and data_batch.no_faktur=?", noBatch, kodeBarang, noFaktur);
    }

    public boolean masihAdaStok(String kodeBarang, String noBatch, String noFaktur) {
        return !noBatch.isBlank() && Sequel.cariExistsSmc("select 1 from gudangbarang where gudangbarang.kode_brng=? and gudangbarang.no_batch=? and gudangbarang.no_faktur=? and gudangbarang.stok<>0", kodeBarang, noBatch, noFaktur);
    }

    public void sesuaikanSisa(String kodeBarang, String noBatch, String noFaktur) {
        Sequel.mengupdatetfIgnoreSmc("data_batch", "sisa=(select ifnull(sum(gudangbarang.stok),0) from gudangbarang where gudangbarang.kode_brng=data_batch.kode_brng and gudangbarang.no_batch=data_batch.no_batch and gudangbarang.no_faktur=data_batch.no_faktur)",
            "no_batch=? and kode_brng=? and no_faktur=?", noBatch, kodeBarang, noFaktur);
    }

    private Set<String> kodeVaksin() {
        final Set<String> kode = new HashSet<>();

        try (PreparedStatement ps = koneksi.prepareStatement("select satu_sehat_mapping_vaksin.kode_brng from satu_sehat_mapping_vaksin"); ResultSet rs = ps.executeQuery()) {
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

    private boolean sesuaiAplikasi(Set<String> vaksin, String kodeBarang) {
        if (vaksin.isEmpty() || AKTIFKANBATCHOBAT == vaksin.contains(kodeBarang)) {
            return true;
        }

        JOptionPane.showMessageDialog(null, AKTIFKANBATCHOBAT
            ? "Maaf, ada barang yang belum dimapping sebagai vaksin, sehingga tidak bisa diproses di aplikasi dengan no. batch aktif..!!"
            : "Maaf, vaksin hanya bisa diproses di aplikasi dengan no. batch aktif..!!");

        return false;
    }

    private double[] cariMargin(String pengaturanHarga, String kodeBarang) {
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

        try (PreparedStatement ps = koneksi.prepareStatement(sql)) {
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

    public String teks(Object nilai) {
        return null == nilai ? "" : nilai.toString().trim();
    }

    private boolean sesuaiRiwayat(String posisi, String nomor, String kodeBarang, String noBatch, String noFaktur) {
        if (noBatch.isBlank()) {
            return true;
        }

        final boolean denganBatch = adaRiwayat(posisi, nomor, kodeBarang, noBatch, noFaktur),
            tanpaBatch = adaRiwayat(posisi, nomor, kodeBarang, "", "");

        return denganBatch == tanpaBatch || AKTIFKANBATCHOBAT == denganBatch;
    }

    private boolean adaRiwayat(String posisi, String nomor, String kodeBarang, String noBatch, String noFaktur) {
        return Sequel.cariExistsSmc("select 1 from riwayat_barang_medis where riwayat_barang_medis.kode_brng=? and riwayat_barang_medis.posisi=? and riwayat_barang_medis.status='Simpan' and riwayat_barang_medis.no_batch=? " +
             "and riwayat_barang_medis.no_faktur=? and (riwayat_barang_medis.keterangan like concat(?,' %') or riwayat_barang_medis.keterangan like concat(?,', %'))", kodeBarang, posisi, noBatch, noFaktur, nomor, nomor);
    }

    private void pesanBatchTidakTerdaftar() {
        JOptionPane.showMessageDialog(null, "Maaf, ada no. batch atau no. faktur yang masih kosong atau belum terdaftar..!!");
    }

    private void pesanBatal() {
        JOptionPane.showMessageDialog(null, AKTIFKANBATCHOBAT
            ? "Maaf, transaksi ini disimpan tanpa no. batch, silahkan batalkan di aplikasi tanpa no. batch..!!"
            : "Maaf, transaksi ini disimpan dengan no. batch, silahkan batalkan di aplikasi dengan no. batch aktif..!!");
    }
}
