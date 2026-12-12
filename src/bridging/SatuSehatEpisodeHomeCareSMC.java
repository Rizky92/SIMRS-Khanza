package bridging;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import fungsi.koneksiDB;
import fungsi.sekuel;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashSet;
import java.util.Set;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;

/**
 * Episode home care (EpisodeOfCare tipe hacc) untuk kunjungan di poliklinik
 * yang dipetakan sebagai home care.
 *
 * Kunjungan dengan tindakan berperan Dokter membuka episode baru dan menutup
 * episode sebelumnya. Kunjungan tanpa tindakan Dokter melanjutkan episode dari
 * kunjungan dokter terakhir. Kunjungan yang tindakannya belum dipetakan tidak
 * dapat ditentukan episodenya, sehingga tidak dikirim.
 */
public final class SatuSehatEpisodeHomeCareSMC {
    public enum Status {
        DOKTER, LANJUTAN, BELUM_DIPETAKAN, TANPA_KUNJUNGAN_DOKTER
    }

    public static final class Kunjungan {
        private final Status status;
        private final String noRawatEpisode;
        private final String keterangan;

        private Kunjungan(Status status, String noRawatEpisode, String keterangan) {
            this.status = status;
            this.noRawatEpisode = noRawatEpisode;
            this.keterangan = keterangan;
        }

        public Status getStatus() {
            return status;
        }

        public String getNoRawatEpisode() {
            return noRawatEpisode;
        }

        public String getKeterangan() {
            return keterangan;
        }

        public boolean isBisaDikirim() {
            return Status.DOKTER == status || Status.LANJUTAN == status;
        }
    }

    private static final String JENIS = "hacc";

    private static final String KUNJUNGAN =
        "select r.no_rawat, ifnull(k.no_rawat_episode, '') as no_rawat_episode, " + tindakan("m.peran = 'Dokter'") + " as dokter, " +
        tindakan("m.kd_jenis_prw is null") + " as belum from reg_periksa r inner join reg_periksa v on v.no_rkm_medis = r.no_rkm_medis " +
        "inner join satu_sehat_mapping_homecare_poli_smc p on p.kd_poli = r.kd_poli left join satu_sehat_kunjungan_episode_smc k on k.no_rawat = r.no_rawat " +
        "where v.no_rawat = ? and r.stts <> 'Batal' and (r.tgl_registrasi, r.jam_reg, r.no_rawat) <= (v.tgl_registrasi, v.jam_reg, v.no_rawat) " +
        "order by r.tgl_registrasi desc, r.jam_reg desc, r.no_rawat desc";

    private final Connection koneksi = koneksiDB.condb();
    private final sekuel Sequel = new sekuel();
    private final ObjectMapper mapper = new ObjectMapper();
    private final Set<String> poli = new HashSet<>();
    private final ApiSatuSehat api;
    private final String link;

    public SatuSehatEpisodeHomeCareSMC(ApiSatuSehat api, String link) {
        this.api = api;
        this.link = link;
    }

    private static String tindakan(String kondisi) {
        StringBuilder sql = new StringBuilder("(");
        for (String tabel : new String[] {"rawat_jl_dr", "rawat_jl_pr", "rawat_jl_drpr"}) {
            if (sql.length() > 1) {
                sql.append(" or ");
            }
            sql.append("exists(select 1 from ").append(tabel).append(" t left join satu_sehat_mapping_homecare_tindakan_smc m on m.kd_jenis_prw = t.kd_jenis_prw ")
                .append("where t.no_rawat = r.no_rawat and ").append(kondisi).append(")");
        }
        return sql.append(")").toString();
    }

    public void muatPoli() {
        Set<String> hasil = new HashSet<>();
        try (PreparedStatement ps = koneksi.prepareStatement("select kd_poli from satu_sehat_mapping_homecare_poli_smc"); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                hasil.add(rs.getString("kd_poli"));
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
        synchronized (poli) {
            poli.clear();
            poli.addAll(hasil);
        }
    }

    public boolean isHomeCare(String kdPoli) {
        synchronized (poli) {
            return poli.contains(kdPoli);
        }
    }

    public Kunjungan tentukan(String noRawat) {
        try (PreparedStatement ps = koneksi.prepareStatement(KUNJUNGAN)) {
            ps.setString(1, noRawat);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next() || !noRawat.equals(rs.getString("no_rawat"))) {
                    return null;
                }
                String episode = rs.getString("no_rawat_episode");
                if (!episode.isBlank()) {
                    return episode.equals(noRawat) ? dokter(noRawat) : lanjutan(episode);
                }
                if (rs.getBoolean("belum")) {
                    return new Kunjungan(Status.BELUM_DIPETAKAN, "", "Tindakan Belum Dipetakan : " + tindakanBelumDipetakan(noRawat));
                }
                if (rs.getBoolean("dokter")) {
                    return dokter(noRawat);
                }
                while (rs.next()) {
                    String sebelumnya = rs.getString("no_rawat");
                    episode = rs.getString("no_rawat_episode");
                    if (!episode.isBlank()) {
                        return lanjutan(episode);
                    }
                    if (rs.getBoolean("belum")) {
                        return new Kunjungan(Status.BELUM_DIPETAKAN, "", "Tindakan " + sebelumnya + " Belum Dipetakan : " + tindakanBelumDipetakan(sebelumnya));
                    }
                    if (rs.getBoolean("dokter")) {
                        return lanjutan(sebelumnya);
                    }
                }
                return new Kunjungan(Status.TANPA_KUNJUNGAN_DOKTER, "", "Belum Ada Kunjungan Dokter");
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
        return null;
    }

    private static Kunjungan dokter(String noRawat) {
        return new Kunjungan(Status.DOKTER, noRawat, "Kunjungan Dokter");
    }

    private static Kunjungan lanjutan(String noRawatEpisode) {
        return new Kunjungan(Status.LANJUTAN, noRawatEpisode, "Lanjutan " + noRawatEpisode);
    }

    private String tindakanBelumDipetakan(String noRawat) {
        return Sequel.cariIsiSmc(
            "select group_concat(distinct t.kd_jenis_prw order by t.kd_jenis_prw separator ', ') from (select kd_jenis_prw from rawat_jl_dr where no_rawat = ? " +
            "union select kd_jenis_prw from rawat_jl_pr where no_rawat = ? union select kd_jenis_prw from rawat_jl_drpr where no_rawat = ?) t " +
            "left join satu_sehat_mapping_homecare_tindakan_smc m on m.kd_jenis_prw = t.kd_jenis_prw where m.kd_jenis_prw is null", noRawat, noRawat, noRawat
        );
    }

    /**
     * Mengambil ID EpisodeOfCare untuk kunjungan dokter pembuka episode, dan
     * membuatnya di Satu Sehat bila belum ada. Episode yang dibuat setelah
     * episode berikutnya sudah terkirim langsung berstatus finished.
     *
     * @return ID EpisodeOfCare, atau string kosong bila gagal
     */
    public String siapkanEpisode(String noRawatEpisode, String idPasien, String namaPasien) {
        String id = Sequel.cariIsiSmc("select id_episodeofcare from satu_sehat_episodeofcare_smc where no_rawat = ?", noRawatEpisode);
        if (!id.isBlank()) {
            return id;
        }

        String mulai = Sequel.cariIsiSmc("select concat(tgl_registrasi, ' ', jam_reg) from reg_periksa where no_rawat = ?", noRawatEpisode);
        String berikutnya = Sequel.cariIsiSmc(
            "select e.no_rawat from satu_sehat_episodeofcare_smc e inner join reg_periksa r on r.no_rawat = e.no_rawat inner join reg_periksa o on o.no_rkm_medis = r.no_rkm_medis " +
            "where o.no_rawat = ? and e.jenis = ? and (r.tgl_registrasi, r.jam_reg, r.no_rawat) > (o.tgl_registrasi, o.jam_reg, o.no_rawat) " +
            "order by r.tgl_registrasi, r.jam_reg, r.no_rawat limit 1", noRawatEpisode, JENIS
        );
        String selesai = berikutnya.isBlank() ? "" : waktuTerakhir(noRawatEpisode, berikutnya);

        JsonNode hasil = kirim("/EpisodeOfCare", HttpMethod.POST, episode("", noRawatEpisode, idPasien, namaPasien, mulai, selesai));
        id = hasil == null ? "" : hasil.path("id").asText();
        if (id.isBlank()) {
            return "";
        }
        if (!Sequel.menyimpantfSmc("satu_sehat_episodeofcare_smc", "no_rawat, jenis, id_episodeofcare, tgl_selesai", noRawatEpisode, JENIS, id, selesai.isBlank() ? null : selesai)) {
            System.out.println("Notif : EpisodeOfCare " + id + " sudah terkirim, tetapi gagal disimpan untuk no.rawat " + noRawatEpisode);
            return "";
        }

        tutupSebelumnya(noRawatEpisode, idPasien, namaPasien);
        return id;
    }

    private void tutupSebelumnya(String noRawatEpisode, String idPasien, String namaPasien) {
        try (PreparedStatement ps = koneksi.prepareStatement(
            "select e.no_rawat, e.id_episodeofcare, ifnull(date_format(e.tgl_selesai, '%Y-%m-%d %H:%i:%s'), '') as tgl_selesai, concat(r.tgl_registrasi, ' ', r.jam_reg) as mulai " +
            "from satu_sehat_episodeofcare_smc e " +
            "inner join reg_periksa r on r.no_rawat = e.no_rawat inner join reg_periksa o on o.no_rkm_medis = r.no_rkm_medis where o.no_rawat = ? and e.jenis = ? " +
            "and (r.tgl_registrasi, r.jam_reg, r.no_rawat) < (o.tgl_registrasi, o.jam_reg, o.no_rawat) order by r.tgl_registrasi desc, r.jam_reg desc, r.no_rawat desc limit 1"
        )) {
            ps.setString(1, noRawatEpisode);
            ps.setString(2, JENIS);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    return;
                }
                String sebelumnya = rs.getString("no_rawat");
                String id = rs.getString("id_episodeofcare");
                String selesai = waktuTerakhir(sebelumnya, noRawatEpisode);
                if (selesai.isBlank() || selesai.equals(rs.getString("tgl_selesai"))) {
                    return;
                }
                if (kirim("/EpisodeOfCare/" + id, HttpMethod.PUT, episode(id, sebelumnya, idPasien, namaPasien, rs.getString("mulai"), selesai)) != null) {
                    Sequel.mengupdatetfSmc("satu_sehat_episodeofcare_smc", "tgl_selesai = ?", "no_rawat = ?", selesai, sebelumnya);
                }
            }
        } catch (Exception e) {
            System.out.println("Notif : " + e);
        }
    }

    private String waktuTerakhir(String noRawatEpisode, String noRawatBerikutnya) {
        return Sequel.cariIsiSmc(
            "select concat(r.tgl_registrasi, ' ', r.jam_reg) from reg_periksa r inner join satu_sehat_mapping_homecare_poli_smc p on p.kd_poli = r.kd_poli " +
            "inner join reg_periksa o on o.no_rkm_medis = r.no_rkm_medis inner join reg_periksa n on n.no_rkm_medis = r.no_rkm_medis " +
            "where o.no_rawat = ? and n.no_rawat = ? and r.stts <> 'Batal' and (r.tgl_registrasi, r.jam_reg, r.no_rawat) >= (o.tgl_registrasi, o.jam_reg, o.no_rawat) " +
            "and (r.tgl_registrasi, r.jam_reg, r.no_rawat) < (n.tgl_registrasi, n.jam_reg, n.no_rawat) order by r.tgl_registrasi desc, r.jam_reg desc, r.no_rawat desc limit 1",
            noRawatEpisode, noRawatBerikutnya
        );
    }

    public boolean simpanKunjungan(String noRawat, String noRawatEpisode) {
        return Sequel.executeRawSmc(
            "insert into satu_sehat_kunjungan_episode_smc (no_rawat, no_rawat_episode) values (?, ?) on duplicate key update no_rawat_episode = values(no_rawat_episode)",
            noRawat, noRawatEpisode
        );
    }

    private ObjectNode episode(String id, String noRawatEpisode, String idPasien, String namaPasien, String mulai, String selesai) {
        boolean finished = !selesai.isBlank();
        ObjectNode episode = mapper.createObjectNode();
        episode.put("resourceType", "EpisodeOfCare");
        if (!id.isBlank()) {
            episode.put("id", id);
        }
        episode.putArray("identifier").addObject()
            .put("system", "http://sys-ids.kemkes.go.id/episode-of-care/" + koneksiDB.IDSATUSEHAT())
            .put("value", noRawatEpisode);
        episode.put("status", finished ? "finished" : "active");
        ArrayNode riwayat = episode.putArray("statusHistory");
        ObjectNode aktif = riwayat.addObject();
        aktif.put("status", "active");
        ObjectNode periodeAktif = aktif.putObject("period").put("start", waktu(mulai));
        if (finished) {
            periodeAktif.put("end", waktu(selesai));
            riwayat.addObject()
                .put("status", "finished")
                .putObject("period").put("start", waktu(selesai));
        }
        episode.putArray("type").addObject().putArray("coding").addObject()
            .put("system", "http://terminology.hl7.org/CodeSystem/episodeofcare-type")
            .put("code", JENIS)
            .put("display", "Home and Community Care");
        episode.putObject("patient")
            .put("reference", "Patient/" + idPasien)
            .put("display", namaPasien);
        ObjectNode periode = episode.putObject("period").put("start", waktu(mulai));
        if (finished) {
            periode.put("end", waktu(selesai));
        }
        episode.putObject("managingOrganization")
            .put("reference", "Organization/" + koneksiDB.IDSATUSEHAT());
        return episode;
    }

    private static String waktu(String tanggalJam) {
        return tanggalJam.replace(' ', 'T') + "+07:00";
    }

    private JsonNode kirim(String path, HttpMethod method, ObjectNode body) {
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            headers.add("Authorization", "Bearer " + api.TokenSatuSehat());
            String json = mapper.writeValueAsString(body);
            System.out.println("URL : " + link + path);
            System.out.println("Request JSON : " + json);
            json = api.kirimSmc(link + path, method, new HttpEntity<>(json, headers));
            System.out.println("Result JSON : " + json);
            return mapper.readTree(json);
        } catch (HttpClientErrorException | HttpServerErrorException e) {
            System.out.println("ERROR JSON : " + e.getResponseBodyAsString());
        } catch (Exception e) {
            System.out.println("Notifikasi Bridging : " + e);
        }
        return null;
    }
}
