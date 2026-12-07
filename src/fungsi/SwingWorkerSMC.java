package fungsi;

import javax.swing.SwingWorker;

/**
 * {@link SwingWorker} whose database work can be stopped through a {@link PembatalQuerySMC}.
 *
 * <p>Use it in place of {@code new SwingWorker<T, V>()}, put the background work in {@link #kerjakan()} instead of
 * {@code doInBackground()}, and call {@link PembatalQuerySMC#batalkan()} from the form's {@code dispose()}. The
 * query the work is running is killed, the result sets it is still reading are closed and its later statements
 * fail, so the worker ends instead of filling a closed form.</p>
 */
public abstract class SwingWorkerSMC<T, V> extends SwingWorker<T, V> {
    private final PembatalQuerySMC pembatal;

    protected SwingWorkerSMC(PembatalQuerySMC pembatal) {
        this.pembatal = pembatal;
    }

    protected abstract T kerjakan() throws Exception;

    @Override
    protected final T doInBackground() throws Exception {
        return pembatal.jalankan(this::kerjakan);
    }
}
