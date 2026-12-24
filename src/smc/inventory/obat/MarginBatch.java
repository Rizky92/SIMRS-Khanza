package smc.inventory.obat;

import fungsi.koneksiDB;
import fungsi.validasi;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.swing.JOptionPane;
import javax.swing.JTable;

public class MarginBatch {
    private static final String KOLOM_MARGIN = "ralan, kelas1, kelas2, kelas3, utama, vip, vvip, beliluar, jualbebas, karyawan";
    private static final int JUMLAH_KOLOM = 10;
    private static final int KOLOM_JUMLAH = 0;
    private static final int KOLOM_KODE = 2;

    private final validasi Valid;
    private final JTable tabel;
    private final int kolomBatch;

    public MarginBatch(validasi Valid, JTable tabel, int kolomBatch) {
        this.Valid = Valid;
        this.tabel = tabel;
        this.kolomBatch = kolomBatch;
    }

    public boolean terapkan(int baris, String pengaturanHarga, double harga) {
        final double[] margin = cariMargin(pengaturanHarga, tabel.getValueAt(baris, KOLOM_KODE).toString());

        if (null == margin) {
            return tabel.getValueAt(baris, kolomBatch).toString().isEmpty();
        }

        for (int i = 0; i < JUMLAH_KOLOM; i++) {
            tabel.setValueAt(Valid.roundUp(harga + (harga * (margin[i] / 100)), 100), baris, kolomBatch + 1 + i);
        }

        return true;
    }

    public boolean lengkap(String pengaturanHarga) {
        for (int i = 0; i < tabel.getRowCount(); i++) {
            if (jumlah(tabel.getValueAt(i, KOLOM_JUMLAH)) > 0 && !tabel.getValueAt(i, kolomBatch).toString().isEmpty() && null == cariMargin(pengaturanHarga, tabel.getValueAt(i, KOLOM_KODE).toString())) {
                JOptionPane.showMessageDialog(null, "Maaf, ada obat/alkes/bhp yang margin harga jualnya belum diatur..!!");

                return false;
            }
        }

        return true;
    }

    private double jumlah(Object nilai) {
        try {
            return Double.parseDouble(nilai.toString());
        } catch (RuntimeException e) {
            return 0;
        }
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
