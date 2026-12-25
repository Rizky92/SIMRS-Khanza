package smc.bridging.satusehat;

/**
 * Jenis imunisasi beserta kode grup vaksin KFA dan nama vaksin CVX, sesuai lampiran 2.1 dan 2.2 playbook imunisasi SATUSEHAT.
 */
public enum JenisImunisasiKFA {
    HEPATITIS_B("Hepatitis B", "", "", new String[][] {{"VG45", "HepB"}}),
    BCG("BCG", "", "", new String[][] {{"VG19", "BCG"}}),
    DPT_HB_HIB("DPT-HB-Hib", "198", "DTP-hepB-Hib Pentavalent Non-US", new String[][] {{"VG45", "HepB"}, {"VG17", "HIB"}, {"VG107", "DTAP"}}),
    OPV("OPV", "178", "OPV bivalent", new String[][] {{"VG89", "POLIO"}}),
    IPV("IPV", "10", "IPV", new String[][] {{"VG89", "POLIO"}}),
    CAMPAK_RUBELLA("Campak Rubella", "04", "M/R", new String[][] {{"VG03", "MMR"}}),
    PCV("PCV", "", "", new String[][] {{"VG152", "PneumoPCV"}}),
    ROTAVIRUS("Rotavirus", "", "", new String[][] {{"VG122", "ROTAVIRUS"}}),
    JAPANESE_ENCEPHALITIS_JE("Japanese encephalitis (JE)", "", "", new String[][] {{"VG129", "Japanese encephalitis"}}),
    DT("DT", "", "", new String[][] {{"VG107", "DTAP"}}),
    TD("Td", "", "", new String[][] {{"VG139", "Td"}}),
    HPV("HPV", "", "", new String[][] {{"VG137", "HPV"}}),
    MENINGITIS_MENINGOKOKUS("Meningitis meningokokus", "", "", new String[][] {{"VG108", "MENING"}}),
    YELLOW_FEVER("Yellow fever", "", "", new String[][] {{"VG184", "YELLOWFEVER"}}),
    RABIES("Rabies", "", "", new String[][] {{"VG90", "RABIES"}}),
    PPV("PPV", "", "", new String[][] {{"VG33", "PneumoPPV"}}),
    INFLUENZA("Influenza", "", "", new String[][] {{"VG88", "FLU"}}),
    VARISELA("Varisela", "", "", new String[][] {{"VG21", "VARICELLA"}}),
    MMR("MMR", "03", "MMR", new String[][] {{"VG03", "MMR"}}),
    TIFOID("Tifoid", "", "", new String[][] {{"VG91", "TYPHOID"}}),
    HEPATITIS_A("Hepatitis A", "", "", new String[][] {{"VG85", "HepA"}}),
    HERPES_ZOSTER("Herpes zoster", "", "", new String[][] {{"VG188", "ZOSTER"}}),
    DENGUE("Dengue", "", "", new String[][] {{"VG56", "DENGUE"}}),
    COVID_19("COVID-19", "", "", new String[][] {{"VG213", "COVID-19"}});

    public static final String SYSTEM_GRUP = "http://sys-ids.kemkes.go.id/kfa";
    public static final String SYSTEM_CVX = "http://hl7.org/fhir/sid/cvx";

    private final String nama;
    private final String kodeCVX;
    private final String namaCVX;
    private final String[][] grup;

    JenisImunisasiKFA(String nama, String kodeCVX, String namaCVX, String[][] grup) {
        this.nama = nama;
        this.kodeCVX = kodeCVX;
        this.namaCVX = namaCVX;
        this.grup = grup;
    }

    public String getNama() {
        return nama;
    }

    public String getKodeCVX() {
        return kodeCVX;
    }

    public String getNamaCVX() {
        return namaCVX;
    }

    public String[][] getGrup() {
        return grup;
    }

    public static JenisImunisasiKFA cari(String nama) {
        for (JenisImunisasiKFA jenis : values()) {
            if (jenis.nama.equals(nama)) {
                return jenis;
            }
        }
        return null;
    }
}
