package fungsi;

import com.mysql.jdbc.MySQLConnection;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Cancel handle for the database work a form starts in the background.
 *
 * <p>Work run through {@link #jalankan(Callable)} or {@link #jalankan(Runnable)} is tracked by
 * {@link PelacakQuerySMC}. {@link #batalkan()} kills the query that work is running on the server, closes the
 * result sets it is still reading and makes its later statements fail at once, so a closed form stops holding the
 * shared connection and stops filling its tables. Statements are left open, since some forms reuse them, and
 * commit, rollback and autocommit changes are not refused. Only the work running at the time is cancelled: work
 * started afterwards runs normally, so a form that is shown again can load again.</p>
 */
public final class PembatalQuerySMC {
    private static final ThreadLocal<Jalan> AKTIF = new ThreadLocal<>();
    private final Set<Jalan> berjalan = ConcurrentHashMap.newKeySet();

    public <T> T jalankan(Callable<T> tugas) throws Exception {
        Jalan sebelumnya = AKTIF.get();
        Jalan jalan = new Jalan();
        berjalan.add(jalan);
        AKTIF.set(jalan);
        try {
            return tugas.call();
        } finally {
            berjalan.remove(jalan);
            if (sebelumnya == null) {
                AKTIF.remove();
            } else {
                AKTIF.set(sebelumnya);
            }
        }
    }

    public void jalankan(Runnable tugas) {
        try {
            jalankan(() -> {
                tugas.run();
                return null;
            });
        } catch (RuntimeException e) {
            throw e;
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }

    public void batalkan() {
        for (Jalan jalan : berjalan) {
            jalan.batalkan();
        }
    }

    static Jalan jalanSaatIni() {
        return AKTIF.get();
    }

    static final class Jalan {
        private volatile boolean dibatalkan = false;
        private volatile Kueri kueri;
        private final Set<ResultSet> hasil = Collections.newSetFromMap(new WeakHashMap<>());

        boolean isDibatalkan() {
            return dibatalkan;
        }

        void mulaiKueri(MySQLConnection koneksi) {
            kueri = new Kueri(koneksi);
        }

        void selesaiKueri(ResultSet rs) {
            kueri = null;
            if (rs != null) {
                synchronized (hasil) {
                    hasil.add(rs);
                }
            }
        }

        void batalkan() {
            dibatalkan = true;
            Kueri target = kueri;
            Thread penghenti = new Thread(() -> {
                if (target != null) {
                    try (Connection koneksi = target.koneksi.duplicate(); Statement st = koneksi.createStatement()) {
                        if (kueri == target) {
                            st.execute("KILL QUERY " + target.id);
                        }
                    } catch (SQLException e) {
                        System.out.println("Notif : " + e);
                    }
                }

                List<ResultSet> terbuka;
                synchronized (hasil) {
                    terbuka = new ArrayList<>(hasil);
                    hasil.clear();
                }
                for (ResultSet rs : terbuka) {
                    try {
                        rs.close();
                    } catch (SQLException e) {
                        System.out.println("Notif : " + e);
                    }
                }
            }, "PembatalQuerySMC");
            penghenti.setDaemon(true);
            penghenti.start();
        }
    }

    private static final class Kueri {
        private final MySQLConnection koneksi;
        private final long id;

        Kueri(MySQLConnection koneksi) {
            this.koneksi = koneksi;
            this.id = koneksi.getId();
        }
    }
}
