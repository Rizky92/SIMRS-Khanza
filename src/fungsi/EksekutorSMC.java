package fungsi;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.AbstractExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;

/**
 * Single-thread executor for forms that shut their executor down in {@code dispose()}.
 *
 * <p>Unlike a regular {@link java.util.concurrent.ExecutorService}, it is never shut down for good:
 * {@link #shutdown()} and {@link #shutdownNow()} end the current worker thread, and the next task
 * starts a new one. A disposed form that is shown again can therefore still load in the background.
 * {@link #isShutdown()} and {@link #isTerminated()} always return {@code false} for that reason.</p>
 *
 * <p>Tasks run through a {@link PembatalQuerySMC}, so {@link #shutdownNow()} also stops their database work:
 * the running query is killed, open result sets are closed and later statements are refused.</p>
 */
public final class EksekutorSMC extends AbstractExecutorService {
    private static final AtomicLong NOMOR = new AtomicLong();
    private Pelaksana pelaksana;
    private Pelaksana terakhir;

    @Override
    public synchronized void execute(Runnable tugas) {
        if (pelaksana == null) {
            pelaksana = new Pelaksana();
        }
        Pelaksana aktif = pelaksana;
        aktif.execute(() -> aktif.pembatal.jalankan(tugas));
    }

    @Override
    public void shutdown() {
        Pelaksana lama = lepasPelaksana();
        if (lama != null) {
            lama.shutdown();
        }
    }

    @Override
    public List<Runnable> shutdownNow() {
        Pelaksana lama = lepasPelaksana();
        if (lama == null) {
            return new ArrayList<>();
        }

        lama.pembatal.batalkan();
        return lama.shutdownNow();
    }

    @Override
    public boolean isShutdown() {
        return false;
    }

    @Override
    public boolean isTerminated() {
        return false;
    }

    @Override
    public boolean awaitTermination(long timeout, TimeUnit unit) throws InterruptedException {
        Pelaksana lama;
        synchronized (this) {
            lama = terakhir;
        }
        return lama == null || lama.awaitTermination(timeout, unit);
    }

    private synchronized Pelaksana lepasPelaksana() {
        Pelaksana lama = pelaksana;
        pelaksana = null;
        if (lama != null) {
            terakhir = lama;
        }
        return lama;
    }

    private static final class Pelaksana extends ThreadPoolExecutor {
        private final PembatalQuerySMC pembatal = new PembatalQuerySMC();

        Pelaksana() {
            super(1, 1, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue<>(), tugas -> new Thread(tugas, "EksekutorSMC-" + NOMOR.incrementAndGet()));
        }
    }
}
