package smc.bridging.satusehat;

public interface ResourceStatusWatcher {
    boolean isProcessStopped();

    void retryUntil(int retry, long seconds);
}
