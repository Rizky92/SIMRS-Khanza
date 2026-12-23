package smc.inventory.obat;

import fungsi.koneksiDB;
import fungsi.validasi;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.LinkedHashSet;
import java.util.Set;
import javax.swing.JOptionPane;
import javax.swing.JTable;

/**
 * Memastikan harga jual di data batch selalu memakai margin dari pengaturan harga obat (Umum, Per Jenis, atau Per Barang).
 * Kolom "G" pada form penerimaan hanya menentukan apakah harga di master barang ikut diubah.
 */
public final class MarginBatchHelper {
    private static final String KOLOM_MARGIN = "ralan, kelas1, kelas2, kelas3, utama, vip, vvip, beliluar, jualbebas, karyawan";
    private static final int JUMLAH_KOLOM = 10;
    private static final int KOLOM_JUMLAH = 0;
    private static final int KOLOM_KODE = 2;
    private static final int KOLOM_NAMA = 3;
    private static final int MAKS_BARIS_PESAN = 15;

    private MarginBatchHelper() {
    }

    /**
     * Mengisi kolom harga jual, mulai dari kolomAwal dengan urutan ralan sampai karyawan. Harga di tabel tidak diubah kalau marginnya belum diatur,
     * karena baris tersebut akan ditolak oleh marginLengkap sebelum disimpan.
     */
    public static void terapkan(validasi valid, JTable tabel, int baris, int kolomAwal, String kodeBarang, String pengaturanHarga, double harga) {
        final double[] margin = cariMargin(pengaturanHarga, kodeBarang);
        if (margin == null) {
            return;
        }
        for (int i = 0; i < JUMLAH_KOLOM; i++) {
            tabel.setValueAt(valid.roundUp(harga + (harga * (margin[i] / 100)), 100), baris, kolomAwal + i);
        }
    }

    /**
     * Menampilkan pesan dan mengembalikan false kalau ada barang yang akan disimpan sebagai batch tetapi marginnya belum diatur.
     */
    public static boolean marginLengkap(JTable tabel, int kolomBatch, String pengaturanHarga) {
        final Set<String> barang = tanpaMargin(tabel, kolomBatch, pengaturanHarga);
        if (barang.isEmpty()) {
            return true;
        }
        final StringBuilder pesan = new StringBuilder("Maaf, margin harga jual belum diatur (pengaturan harga : ").append(pengaturanHarga.isBlank() ? "belum dipilih" : pengaturanHarga).append(") untuk :\n");
        barang.stream().limit(MAKS_BARIS_PESAN).forEach(nama -> pesan.append("- ").append(nama).append("\n"));
        if (barang.size() > MAKS_BARIS_PESAN) {
            pesan.append("dan ").append(barang.size() - MAKS_BARIS_PESAN).append(" barang lainnya\n");
        }
        JOptionPane.showMessageDialog(null, pesan.append("\nSilahkan lengkapi dulu di pengaturan harga obat, supaya harga batch tidak tersimpan tanpa margin..!!"));
        return false;
    }

    static Set<String> tanpaMargin(JTable tabel, int kolomBatch, String pengaturanHarga) {
        final Set<String> barang = new LinkedHashSet<>();
        for (int i = 0; i < tabel.getRowCount(); i++) {
            if (jumlah(tabel.getValueAt(i, KOLOM_JUMLAH)) > 0 && !tabel.getValueAt(i, kolomBatch).toString().isEmpty() && cariMargin(pengaturanHarga, tabel.getValueAt(i, KOLOM_KODE).toString()) == null) {
                barang.add(tabel.getValueAt(i, KOLOM_KODE) + " " + tabel.getValueAt(i, KOLOM_NAMA));
            }
        }
        return barang;
    }

    private static double jumlah(Object nilai) {
        try {
            return Double.parseDouble(nilai.toString());
        } catch (RuntimeException e) {
            return 0;
        }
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
                    final double[] margin = new double[JUMLAH_KOLOM];
                    for (int i = 0; i < JUMLAH_KOLOM; i++) {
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
}
