package bridging;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import fungsi.koneksiDB;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;
import org.apache.http.conn.scheme.Scheme;
import org.apache.http.conn.ssl.SSLSocketFactory;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpOutputMessage;
import org.springframework.http.MediaType;
import org.springframework.http.client.HttpComponentsClientHttpRequestFactory;
import org.springframework.http.converter.StringHttpMessageConverter;
import org.springframework.web.client.HttpStatusCodeException;
import org.springframework.web.client.RestTemplate;
import smc.bridging.satusehat.ResourceStatusWatcher;

public class ApiSatuSehat {
    public static final int TOO_MANY_REQUESTS_SMC = 429;
    public static final int BATAS_PERCOBAAN_SMC = 3;
    public static final long JEDA_PERMINTAAN_SMC = 60000;

    private static volatile boolean stoppedSmc = false;
    private static volatile ResourceStatusWatcher resourceStatusWatcherSmc = null;

    private String key,clientid,urlauth,token;
    private long millis,tokenKadaluarsa=0;
    private SSLContext sslContext;
    private SSLSocketFactory sslFactory;
    private Scheme scheme;
    private HttpComponentsClientHttpRequestFactory factory;
    private RestTemplate rest;
    private ApiBPJSAesKeySpec mykey;
    private HttpHeaders header ;
    private JsonNode root;
    private HttpEntity requestEntity;
    private ObjectMapper mapper = new ObjectMapper();

    public ApiSatuSehat(){
        try {
            key = koneksiDB.SECRETKEYSATUSEHAT();
            clientid = koneksiDB.CLIENTIDSATUSEHAT();
            urlauth = koneksiDB.URLAUTHSATUSEHAT();
        } catch (Exception ex) {
            System.out.println("Notifikasi : "+ex);
        }
    }

    public synchronized String TokenSatuSehat() {
        if (stoppedSmc) {
            return token;
        }
        for (int percobaan = 1; percobaan <= BATAS_PERCOBAAN_SMC; percobaan++) {
        if((token!=null)&&(!token.equals(""))&&(System.currentTimeMillis()<tokenKadaluarsa)){
            return token;
        }
            try {
                header = new HttpHeaders();
                header.setContentType(MediaType.APPLICATION_FORM_URLENCODED);
                requestEntity = new HttpEntity("client_id=" + clientid + "&client_secret=" + key, header);
                root = mapper.readTree(getRest().exchange(urlauth + "/accesstoken?grant_type=client_credentials", HttpMethod.POST, requestEntity, String.class).getBody());
                token = root.path("access_token").asText();
            tokenKadaluarsa=System.currentTimeMillis()+((root.path("expires_in").asLong(0)-120)*1000);
                break;
            } catch (Exception ex) {
                System.out.println("Notifikasi : " + ex);
                if (!isTooManyRequestsSmc(ex)) {
                    break;
                }
                if (percobaan >= BATAS_PERCOBAAN_SMC) {
                    stopSmc();
                    break;
                }
                if (!waitSmc(percobaan)) {
                    break;
                }
            }
        }
        return token;
    }

    public long GetUTCdatetimeAsString(){
        millis = System.currentTimeMillis();
        return millis/1000;
    }

    public String Decrypt(String data,String utc)throws NoSuchPaddingException, NoSuchAlgorithmException, InvalidAlgorithmParameterException, InvalidKeyException, BadPaddingException, IllegalBlockSizeException {
        System.out.println(data);
        mykey = ApiBPJSEnc.generateKey(clientid+key+utc);
        data=ApiBPJSEnc.decrypt(data, mykey.getKey(), mykey.getIv());
        data=ApiBPJSLZString.decompressFromEncodedURIComponent(data);
        System.out.println(data);
        return data;
    }

    public synchronized RestTemplate getRest() throws NoSuchAlgorithmException, KeyManagementException {
        if(rest==null){
            sslContext = SSLContext.getInstance("TLSv1.2");
            TrustManager[] trustManagers= {
                new X509TrustManager() {
                    public X509Certificate[] getAcceptedIssuers() {return null;}
                    public void checkServerTrusted(X509Certificate[] arg0, String arg1)throws CertificateException {}
                    public void checkClientTrusted(X509Certificate[] arg0, String arg1)throws CertificateException {}
                }
            };
            sslContext.init(null,trustManagers , new SecureRandom());
            sslFactory=new SSLSocketFactory(sslContext,SSLSocketFactory.ALLOW_ALL_HOSTNAME_VERIFIER);
            scheme=new Scheme("https",443,sslFactory);
            factory=new HttpComponentsClientHttpRequestFactory();
            factory.getHttpClient().getConnectionManager().getSchemeRegistry().register(scheme);
            rest=new RestTemplate(factory);
            //JSON dikirim UTF-8, bawaan Spring memakai ISO-8859-1 sehingga simbol seperti derajat rusak
            rest.getMessageConverters().add(0,new StringHttpMessageConverter(){
                @Override
                protected Long getContentLength(String isi,MediaType tipe) {
                    return (long)isi.getBytes(StandardCharsets.UTF_8).length;
                }
                @Override
                protected void writeInternal(String isi,HttpOutputMessage output) throws IOException {
                    output.getBody().write(isi.getBytes(StandardCharsets.UTF_8));
                    output.getBody().flush();
                }
            });
        }
        return rest;
    }

    public static void setResourceStatusWatcherSmc(ResourceStatusWatcher watcher) {
        resourceStatusWatcherSmc = watcher;
    }

    public static ResourceStatusWatcher getResourceStatusWatcherSmc() {
        return resourceStatusWatcherSmc;
    }

    public static boolean isStoppedSmc() {
        return stoppedSmc;
    }

    public static void resetStoppedSmc() {
        stoppedSmc = false;
    }

    public static boolean isTooManyRequestsSmc(Throwable e) {
        if (e instanceof HttpStatusCodeException) {
            return TOO_MANY_REQUESTS_SMC == ((HttpStatusCodeException) e).getStatusCode().value();
        }
        return (null != e) && (null != e.getMessage()) && (e.getMessage().contains("[" + TOO_MANY_REQUESTS_SMC + "]"));
    }

    private static void stopSmc() {
        stoppedSmc = true;
        System.out.println("Notifikasi : Permintaan ke Satu Sehat masih dibatasi (HTTP " + TOO_MANY_REQUESTS_SMC + ") setelah " + BATAS_PERCOBAAN_SMC + " percobaan, sisa proses pengiriman dihentikan...");
    }

    private static boolean waitSmc(int percobaan) {
        long total = JEDA_PERMINTAAN_SMC / 1000;
        ResourceStatusWatcher watcher = resourceStatusWatcherSmc;
        if (null == watcher) {
            System.out.println("Notifikasi : Permintaan ke Satu Sehat dibatasi (HTTP " + TOO_MANY_REQUESTS_SMC + "), menunggu " + total + " detik sebelum percobaan ke-" + (percobaan + 1) + "...");
        }
        for (long sisa = total; sisa > 0; sisa--) {
            if (null != watcher) {
                if (watcher.isProcessStopped()) {
                    return false;
                }
                watcher.retryUntil(percobaan, sisa);
            }
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return false;
            }
        }
        return true;
    }

    public String kirimSmc(String url, HttpMethod method, HttpEntity request) throws Exception {
        for (int percobaan = 1;; percobaan++) {
            try {
                return getRest().exchange(url, method, request, String.class).getBody();
            } catch (Exception e) {
                if (!isTooManyRequestsSmc(e)) {
                    throw e;
                }
                if (percobaan >= BATAS_PERCOBAAN_SMC) {
                    stopSmc();
                    throw e;
                }
                if (!waitSmc(percobaan)) {
                    throw e;
                }
            }
        }
    }
}
