SET FOREIGN_KEY_CHECKS=0;

ALTER TABLE `admisi_skoring_tolac`
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pembukaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendataran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penurunan_kepala` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skoring` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_keputusan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

CREATE TABLE IF NOT EXISTS `antrifotokelahiranbayismc`  (
  `no_rkm_medis` varchar(15) NOT NULL,
  PRIMARY KEY (`no_rkm_medis`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `antriloketcetak_smc`  (
  `nomor` varchar(6) NOT NULL,
  `tanggal` date NOT NULL,
  `jam` time NULL DEFAULT NULL,
  `jam_panggil` time NULL DEFAULT NULL,
  `no_rawat` varchar(17) NULL DEFAULT NULL,
  `no_rkm_medis` varchar(15) NULL DEFAULT NULL,
  PRIMARY KEY (`tanggal`, `nomor`) USING BTREE,
  INDEX `antriloketcetak_smc_jam_IDX`(`jam`) USING BTREE,
  INDEX `antriloketcetak_smc_tanggal_IDX`(`tanggal`) USING BTREE,
  INDEX `antriloketcetak_smc_no_rawat_IDX`(`no_rawat`) USING BTREE,
  INDEX `antriloketcetak_smc_no_rkm_medis_IDX`(`no_rkm_medis`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `antriloketfarmasi_smc`  (
  `nomor` varchar(6) NOT NULL,
  `tanggal` date NOT NULL,
  `jam` time NULL DEFAULT NULL,
  `jam_panggil` time NULL DEFAULT NULL,
  `no_resep` varchar(14) NULL DEFAULT NULL,
  PRIMARY KEY (`tanggal`, `nomor`) USING BTREE,
  INDEX `antriloketfarmasi_smc_jam_IDX`(`jam`) USING BTREE,
  INDEX `antriloketfarmasi_smc_tanggal_IDX`(`tanggal`) USING BTREE,
  INDEX `antriloketfarmasi_smc_no_resep_IDX`(`no_resep`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `antriloketsmc`  (
  `loket` int(11) NOT NULL,
  `antrian` varchar(6) NOT NULL,
  INDEX `loket`(`loket`) USING BTREE,
  INDEX `antrian`(`antrian`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `antripintu_smc`  (
  `kd_pintu` varchar(20) NOT NULL DEFAULT '',
  `no_rawat` varchar(17) NOT NULL,
  `status` enum('0','1','2') NOT NULL
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `asuhan_gizi` ADD COLUMN IF NOT EXISTS `alergi_ayam` enum('Ya','Tidak') NULL DEFAULT NULL AFTER `nip`;

ALTER TABLE `asuhan_gizi` DROP FOREIGN KEY IF EXISTS `asuhan_gizi_ibfk_2`;

ALTER TABLE `asuhan_gizi` ADD CONSTRAINT `asuhan_gizi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `asuhan_gizi`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lla` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ulna` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bbideal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bbperu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tbperu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bbpertb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_llaperu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_biokimia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pola_makan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_personal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_intervensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `bayar_piutang` MODIFY COLUMN IF EXISTS `no_rawat` varchar(40) NOT NULL AFTER `catatan`;

ALTER TABLE `billing` DROP INDEX IF EXISTS `noindex`;

ALTER TABLE `booking_operasi` ADD COLUMN IF NOT EXISTS `catatan` varchar(500) NULL DEFAULT NULL AFTER `kd_ruang_ok`;

ALTER TABLE `booking_operasi` ADD INDEX IF NOT EXISTS `booking_operasi_catatan_IDX`(`catatan`) USING BTREE;

ALTER TABLE `booking_operasi` DROP FOREIGN KEY IF EXISTS `booking_operasi_ibfk_3`;

ALTER TABLE `booking_operasi` ADD CONSTRAINT `booking_operasi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `booking_registrasi` ADD COLUMN IF NOT EXISTS `no_rawat` varchar(17) NULL DEFAULT NULL AFTER `status`;

ALTER TABLE `booking_registrasi` MODIFY COLUMN IF EXISTS `kd_dokter` varchar(20) NOT NULL AFTER `tanggal_periksa`;

ALTER TABLE `booking_registrasi` MODIFY COLUMN IF EXISTS `status` enum('Terdaftar','Belum','Batal','Dokter Berhalangan','Checkin') NULL DEFAULT NULL AFTER `waktu_kunjungan`;

ALTER TABLE `booking_registrasi` ADD INDEX IF NOT EXISTS `tanggal_booking`(`tanggal_booking`) USING BTREE;

ALTER TABLE `booking_registrasi` ADD INDEX IF NOT EXISTS `tanggal_periksa`(`tanggal_periksa`) USING BTREE;

ALTER TABLE `booking_registrasi` ADD INDEX IF NOT EXISTS `no_rawat`(`no_rawat`) USING BTREE;

ALTER TABLE `booking_registrasi` DROP FOREIGN KEY IF EXISTS `booking_registrasi_ibfk_1`;

ALTER TABLE `booking_registrasi` ADD CONSTRAINT `booking_registrasi_ibfk_1` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS `bridging_apotek_bpjs`  (
  `no_sjp` varchar(40) NOT NULL,
  `no_sep` varchar(40) NOT NULL,
  `no_resep` varchar(5) NOT NULL,
  `tgl_resep` datetime NOT NULL,
  `tgl_pelayanan` datetime NOT NULL,
  `jenis_obat` enum('1','2','3') NOT NULL,
  `iterasi` enum('0','1','2') NOT NULL,
  `kd_poli` varchar(10) NULL DEFAULT NULL,
  `nm_poli` varchar(100) NULL DEFAULT NULL,
  `kodedpjp` varchar(10) NULL DEFAULT NULL,
  `nmdpjp` varchar(100) NULL DEFAULT NULL,
  `user` varchar(25) NULL DEFAULT NULL,
  PRIMARY KEY (`no_sjp`) USING BTREE,
  INDEX `no_sep`(`no_sep`) USING BTREE,
  INDEX `no_resep`(`no_resep`) USING BTREE,
  CONSTRAINT `bridging_apotek_bpjs_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `bridging_sep` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `bridging_apotek_bpjs_obat`  (
  `no_sjp` varchar(40) NOT NULL,
  `kode_brng_apotek_bpjs` varchar(15) NOT NULL,
  `nama_brng_apotek_bpjs` varchar(200) NULL DEFAULT NULL,
  `jumlah` double NOT NULL,
  `signa1` double NOT NULL,
  `signa2` double NOT NULL,
  `jml_hari` double NOT NULL,
  `harga` double NOT NULL,
  `subtotal` double NOT NULL,
  `kandungan` varchar(10) NULL DEFAULT NULL,
  `no_racik` varchar(2) NULL DEFAULT NULL,
  PRIMARY KEY (`no_sjp`, `kode_brng_apotek_bpjs`) USING BTREE,
  INDEX `no_racik`(`no_racik`) USING BTREE,
  CONSTRAINT `bridging_apotek_bpjs_obat_ibfk_1` FOREIGN KEY (`no_sjp`) REFERENCES `bridging_apotek_bpjs` (`no_sjp`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `bridging_apotek_bpjs_racikan`  (
  `no_sjp` varchar(40) NOT NULL,
  `nama_racik` varchar(100) NOT NULL,
  `kd_racik` varchar(3) NOT NULL,
  `jml_dr` int(11) NOT NULL,
  `aturan_pakai` varchar(150) NOT NULL,
  `keterangan` varchar(50) NOT NULL,
  `no_racik` varchar(2) NOT NULL,
  PRIMARY KEY (`no_sjp`, `no_racik`) USING BTREE,
  INDEX `kd_racik`(`kd_racik`) USING BTREE,
  CONSTRAINT `bridging_apotek_bpjs_racikan_ibfk_1` FOREIGN KEY (`no_sjp`) REFERENCES `bridging_apotek_bpjs` (`no_sjp`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `bridging_apotek_bpjs_racikan_ibfk_2` FOREIGN KEY (`kd_racik`) REFERENCES `metode_racik` (`kd_racik`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `bridging_resep_apotek_bpjs_nonracikan` DROP FOREIGN KEY IF EXISTS `bridging_resep_apotek_bpjs_nonracikan_ibfk_2`;

ALTER TABLE `bridging_resep_apotek_bpjs_nonracikan` DROP FOREIGN KEY IF EXISTS `bridging_resep_apotek_bpjs_nonracikan_ibfk_3`;

ALTER TABLE `bridging_resep_apotek_bpjs_racikan` DROP FOREIGN KEY IF EXISTS `bridging_resep_apotek_bpjs_racikan_ibfk_2`;

ALTER TABLE `bridging_resep_apotek_bpjs_racikan` DROP FOREIGN KEY IF EXISTS `bridging_resep_apotek_bpjs_racikan_ibfk_3`;

ALTER TABLE `bridging_sep` ADD INDEX IF NOT EXISTS `bridging_sep_ibfk_2`(`tglsep`) USING BTREE;

ALTER TABLE `bridging_sep` ADD INDEX IF NOT EXISTS `bridging_sep_ibfk_3`(`jnspelayanan`) USING BTREE;

ALTER TABLE `bridging_sep` ADD INDEX IF NOT EXISTS `bridging_sep_ibfk_4`(`kddpjp`) USING BTREE;

ALTER TABLE `bridging_sep` ADD INDEX IF NOT EXISTS `bridging_sep_ibfk_5`(`tglsep`, `no_sep`) USING BTREE;

ALTER TABLE `bridging_surat_kontrol_bpjs` MODIFY COLUMN IF EXISTS `nm_dokter_bpjs` varchar(100) NULL DEFAULT NULL AFTER `kd_dokter_bpjs`;

CREATE TABLE IF NOT EXISTS `bridging_sep_manual`  (
  `no_sep` varchar(40) NOT NULL,
  `tgl_simpan` datetime NOT NULL,
  PRIMARY KEY (`no_sep`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `catatan_adime_gizi` DROP FOREIGN KEY IF EXISTS `catatan_adime_gizi_ibfk_2`;

ALTER TABLE `catatan_adime_gizi` ADD CONSTRAINT `catatan_adime_gizi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_adime_gizi`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_asesmen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_monitoring` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_nutritionorder` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_anestesi_sedasi` DROP FOREIGN KEY IF EXISTS `catatan_anestesi_sedasi_ibfk_2`;

ALTER TABLE `catatan_anestesi_sedasi` ADD CONSTRAINT `catatan_anestesi_sedasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip_perawat_ok`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_anestesi_sedasi` DROP FOREIGN KEY IF EXISTS `catatan_anestesi_sedasi_ibfk_3`;

ALTER TABLE `catatan_anestesi_sedasi` ADD CONSTRAINT `catatan_anestesi_sedasi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip_perawat_anestesi`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_anestesi_sedasi` DROP FOREIGN KEY IF EXISTS `catatan_anestesi_sedasi_ibfk_4`;

ALTER TABLE `catatan_anestesi_sedasi` ADD CONSTRAINT `catatan_anestesi_sedasi_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter_anestesi`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_anestesi_sedasi` DROP FOREIGN KEY IF EXISTS `catatan_anestesi_sedasi_ibfk_5`;

ALTER TABLE `catatan_anestesi_sedasi` ADD CONSTRAINT `catatan_anestesi_sedasi_ibfk_5` FOREIGN KEY IF NOT EXISTS (`kd_dokter_bedah`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_anestesi_sedasi`
  MODIFY COLUMN IF EXISTS `id_observation_dokter_bedah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perawat_ok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perawat_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diagnosa_pre` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diagnosa_pasca` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_jam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_o2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_rhesus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_hb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_ht` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_leko` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_trombo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_btct` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_gds` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pre_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_hipotensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_tci` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_cpb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_ventilasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_bronkoskopi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_glidescopi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_usg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_stimulator` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_arteri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_cvp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_etco` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_stetoskop` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_nibp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_ngt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_bis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_cath` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_kateter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_temp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mon_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_asa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penyulit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_perencanaan` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_cairan_hemodialisa` ADD COLUMN IF NOT EXISTS `ttl_input` varchar(10) NULL DEFAULT '0' AFTER `nip`;

ALTER TABLE `catatan_cairan_hemodialisa` ADD COLUMN IF NOT EXISTS `ufg` varchar(10) NULL DEFAULT '0' AFTER `ttl_input`;

ALTER TABLE `catatan_cairan_hemodialisa` ADD COLUMN IF NOT EXISTS `ttl_output` varchar(10) NULL DEFAULT '0' AFTER `ufg`;

ALTER TABLE `catatan_cairan_hemodialisa` ADD COLUMN IF NOT EXISTS `balance` varchar(10) NULL DEFAULT '0' AFTER `ttl_output`;

ALTER TABLE `catatan_cairan_hemodialisa` DROP FOREIGN KEY IF EXISTS `catatan_cairan_hemodialisa_ibfk_2`;

ALTER TABLE `catatan_cairan_hemodialisa` ADD CONSTRAINT `catatan_cairan_hemodialisa_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_cairan_hemodialisa`
  MODIFY COLUMN IF EXISTS `id_observation_minum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_infus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tranfusi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sisa_priming` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_wash_out` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_urine` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendarahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_muntah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_cek_gds` DROP FOREIGN KEY IF EXISTS `catatan_cek_gds_ibfk_2`;

ALTER TABLE `catatan_cek_gds` ADD CONSTRAINT `catatan_cek_gds_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_cek_gds`
  MODIFY COLUMN IF EXISTS `id_observation_gds` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_insulin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obat_gula` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_infus_ralan` DROP FOREIGN KEY IF EXISTS `catatan_infus_ralan_ibfk_2`;

ALTER TABLE `catatan_infus_ralan` ADD CONSTRAINT `catatan_infus_ralan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_keperawatan_ralan` DROP FOREIGN KEY IF EXISTS `catatan_keperawatan_ralan_ibfk_2`;

ALTER TABLE `catatan_keperawatan_ralan` ADD CONSTRAINT `catatan_keperawatan_ralan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_keperawatan_ralan`
  MODIFY COLUMN IF EXISTS `id_observation_uraian` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_keperawatan_ranap` DROP FOREIGN KEY IF EXISTS `catatan_keperawatan_ranap_ibfk_2`;

ALTER TABLE `catatan_keperawatan_ranap` ADD CONSTRAINT `catatan_keperawatan_ranap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_keperawatan_ranap`
  MODIFY COLUMN IF EXISTS `id_observation_uraian` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_keseimbangan_cairan` MODIFY COLUMN IF EXISTS `infus` double NOT NULL DEFAULT 0 AFTER `jam_rawat`;

ALTER TABLE `catatan_keseimbangan_cairan` MODIFY COLUMN IF EXISTS `tranfusi` double NOT NULL DEFAULT 0 AFTER `infus`;

ALTER TABLE `catatan_keseimbangan_cairan` MODIFY COLUMN IF EXISTS `minum` double NOT NULL DEFAULT 0 AFTER `tranfusi`;

ALTER TABLE `catatan_keseimbangan_cairan` MODIFY COLUMN IF EXISTS `urine` double NOT NULL DEFAULT 0 AFTER `minum`;

ALTER TABLE `catatan_keseimbangan_cairan` MODIFY COLUMN IF EXISTS `drain` double NOT NULL DEFAULT 0 AFTER `urine`;

ALTER TABLE `catatan_keseimbangan_cairan` MODIFY COLUMN IF EXISTS `ngt` double NOT NULL DEFAULT 0 AFTER `drain`;

ALTER TABLE `catatan_keseimbangan_cairan` MODIFY COLUMN IF EXISTS `iwl` double NOT NULL DEFAULT 0 AFTER `ngt`;

ALTER TABLE `catatan_keseimbangan_cairan` MODIFY COLUMN IF EXISTS `keseimbangan` double NOT NULL DEFAULT 0 AFTER `iwl`;

ALTER TABLE `catatan_keseimbangan_cairan` DROP FOREIGN KEY IF EXISTS `catatan_keseimbangan_cairan_ibfk_2`;

ALTER TABLE `catatan_keseimbangan_cairan` ADD CONSTRAINT `catatan_keseimbangan_cairan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_keseimbangan_cairan`
  MODIFY COLUMN IF EXISTS `id_observation_infus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tranfusi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_minum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_urine` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_drain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ngt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_iwl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keseimbangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_bayi` DROP FOREIGN KEY IF EXISTS `catatan_observasi_bayi_ibfk_1`;

ALTER TABLE `catatan_observasi_bayi` ADD CONSTRAINT `catatan_observasi_bayi_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_bayi`
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nch` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ikterik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_retraksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ogt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_asi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_chbp` DROP FOREIGN KEY IF EXISTS `catatan_observasi_chbp_ibfk_2`;

ALTER TABLE `catatan_observasi_chbp` ADD CONSTRAINT `catatan_observasi_chbp_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_chbp`
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ppv` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_hemodialisa` ADD COLUMN IF NOT EXISTS `rr` varchar(10) NULL DEFAULT NULL AFTER `nip`;

ALTER TABLE `catatan_observasi_hemodialisa` ADD COLUMN IF NOT EXISTS `ufv` varchar(10) NULL DEFAULT NULL AFTER `rr`;

ALTER TABLE `catatan_observasi_hemodialisa` DROP FOREIGN KEY IF EXISTS `catatan_observasi_hemodialisa_ibfk_2`;

ALTER TABLE `catatan_observasi_hemodialisa` ADD CONSTRAINT `catatan_observasi_hemodialisa_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_hemodialisa`
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_qb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_qd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_arteri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vena` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tmp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ufr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ufg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barcode` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_igd` DROP FOREIGN KEY IF EXISTS `catatan_observasi_igd_ibfk_2`;

ALTER TABLE `catatan_observasi_igd` ADD CONSTRAINT `catatan_observasi_igd_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_igd`
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_induksi_persalinan` DROP FOREIGN KEY IF EXISTS `catatan_observasi_induksi_persalinan_ibfk_2`;

ALTER TABLE `catatan_observasi_induksi_persalinan` ADD CONSTRAINT `catatan_observasi_induksi_persalinan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_induksi_persalinan`
  MODIFY COLUMN IF EXISTS `id_observation_induksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_ranap` DROP FOREIGN KEY IF EXISTS `catatan_observasi_ranap_ibfk_2`;

ALTER TABLE `catatan_observasi_ranap` ADD CONSTRAINT `catatan_observasi_ranap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_ranap`
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_ranap_kebidanan` DROP FOREIGN KEY IF EXISTS `catatan_observasi_ranap_kebidanan_ibfk_2`;

ALTER TABLE `catatan_observasi_ranap_kebidanan` ADD CONSTRAINT `catatan_observasi_ranap_kebidanan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_ranap_kebidanan`
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ppv` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_ranap_postpartum` DROP FOREIGN KEY IF EXISTS `catatan_observasi_ranap_postpartum_ibfk_2`;

ALTER TABLE `catatan_observasi_ranap_postpartum` ADD CONSTRAINT `catatan_observasi_ranap_postpartum_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_ranap_postpartum`
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tfu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontraksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perdarahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_restrain_nonfarma` DROP FOREIGN KEY IF EXISTS `catatan_observasi_restrain_nonfarma_ibfk_2`;

ALTER TABLE `catatan_observasi_restrain_nonfarma` ADD CONSTRAINT `catatan_observasi_restrain_nonfarma_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_restrain_nonfarma`
  MODIFY COLUMN IF EXISTS `id_observation_tangan_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tangan_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kaki_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kaki_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_badan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edema` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_iritasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sirkulasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_ruang_ok` DROP FOREIGN KEY IF EXISTS `catatan_observasi_ruang_ok_ibfk_2`;

ALTER TABLE `catatan_observasi_ruang_ok` ADD CONSTRAINT `catatan_observasi_ruang_ok_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_ruang_ok`
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_observasi_ventilator` DROP FOREIGN KEY IF EXISTS `catatan_observasi_ventilator_ibfk_2`;

ALTER TABLE `catatan_observasi_ventilator` ADD CONSTRAINT `catatan_observasi_ventilator_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_observasi_ventilator`
  MODIFY COLUMN IF EXISTS `id_observation_mode` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pakar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_peep` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ee` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_pengkajian_paska_operasi` DROP FOREIGN KEY IF EXISTS `catatan_pengkajian_paska_operasi_ibfk_2`;

ALTER TABLE `catatan_pengkajian_paska_operasi` ADD CONSTRAINT `catatan_pengkajian_paska_operasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_pengkajian_paska_operasi`
  MODIFY COLUMN IF EXISTS `id_observation_rawat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laborat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_perawatan` DROP FOREIGN KEY IF EXISTS `catatan_perawatan_ibfk_2`;

ALTER TABLE `catatan_perawatan` ADD CONSTRAINT `catatan_perawatan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_perawatan`
  MODIFY COLUMN IF EXISTS `id_observation_catatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `catatan_persalinan` DROP FOREIGN KEY IF EXISTS `catatan_persalinan_ibfk_2`;

ALTER TABLE `catatan_persalinan` ADD CONSTRAINT `catatan_persalinan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_persalinan` DROP FOREIGN KEY IF EXISTS `catatan_persalinan_ibfk_3`;

ALTER TABLE `catatan_persalinan` ADD CONSTRAINT `catatan_persalinan_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `catatan_persalinan`
  MODIFY COLUMN IF EXISTS `id_observation_catatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kala1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kala2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kala3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kala_jumlah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perineum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jahitan_luar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jahitan_dalam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kelainan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ketuban` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_placenta` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ukuran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tali_pusat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_insertio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_darah_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_darah_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_darah_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_darah_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_darah_jumlah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontraksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ppv` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_pengobatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_selesai` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bidan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kesiapan_anestesi` DROP FOREIGN KEY IF EXISTS `checklist_kesiapan_anestesi_ibfk_1`;

ALTER TABLE `checklist_kesiapan_anestesi` ADD CONSTRAINT `checklist_kesiapan_anestesi_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kesiapan_anestesi` DROP FOREIGN KEY IF EXISTS `checklist_kesiapan_anestesi_ibfk_2`;

ALTER TABLE `checklist_kesiapan_anestesi` ADD CONSTRAINT `checklist_kesiapan_anestesi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kesiapan_anestesi`
  MODIFY COLUMN IF EXISTS `id_observation_dokter_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_teknik_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_listrik1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_listrik2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_listrik3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_listrik4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gasmedis1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gasmedis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gasmedis3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gasmedis4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gasmedis5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gasmedis6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mesinanes1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mesinanes2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mesinanes3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mesinanes4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mesinanes5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannapas9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainlain8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obatobat1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obatobat2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obatobat3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obatobat4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obatobat5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obatobat6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_keluar_hcu` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_keluar_hcu_ibfk_1`;

ALTER TABLE `checklist_kriteria_keluar_hcu` ADD CONSTRAINT `checklist_kriteria_keluar_hcu_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_keluar_hcu`
  MODIFY COLUMN IF EXISTS `id_observation_kriteria1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria11` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria12` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_keluar_icu` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_keluar_icu_ibfk_1`;

ALTER TABLE `checklist_kriteria_keluar_icu` ADD CONSTRAINT `checklist_kriteria_keluar_icu_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_keluar_icu`
  MODIFY COLUMN IF EXISTS `id_observation_kriteria1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kriteria11` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_keluar_isolasi` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_keluar_isolasi_ibfk_2`;

ALTER TABLE `checklist_kriteria_keluar_isolasi` ADD CONSTRAINT `checklist_kriteria_keluar_isolasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_keluar_isolasi`
  MODIFY COLUMN IF EXISTS `id_observation_gejala_membaik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_transmisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pedoman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_persetujuan_dpjp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_keputusan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_keluar_nicu` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_keluar_nicu_ibfk_1`;

ALTER TABLE `checklist_kriteria_keluar_nicu` ADD CONSTRAINT `checklist_kriteria_keluar_nicu_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_keluar_nicu`
  MODIFY COLUMN IF EXISTS `id_observation_resp_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nutri_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nutri_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nutri_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_infeksi_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_infeksi_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_infeksi_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_keputusan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_keluar_picu` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_keluar_picu_ibfk_1`;

ALTER TABLE `checklist_kriteria_keluar_picu` ADD CONSTRAINT `checklist_kriteria_keluar_picu_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_keluar_picu`
  MODIFY COLUMN IF EXISTS `id_observation_klinis_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebutuhan_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebutuhan_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebutuhan_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebutuhan_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindak_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindak_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindak_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindak_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_keputusan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_masuk_hcu` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_masuk_hcu_ibfk_1`;

ALTER TABLE `checklist_kriteria_masuk_hcu` ADD CONSTRAINT `checklist_kriteria_masuk_hcu_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_masuk_hcu`
  MODIFY COLUMN IF EXISTS `id_observation_kardiologi1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiologi2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiologi3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiologi4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiologi5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiologi6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernapasan1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernapasan2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernapasan3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_syaraf1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_syaraf2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_syaraf3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_syaraf4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pencernaan1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pencernaan2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pencernaan3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pencernaan4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pembedahan1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pembedahan2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hematologi1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hematologi2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_infeksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_masuk_icu` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_masuk_icu_ibfk_1`;

ALTER TABLE `checklist_kriteria_masuk_icu` ADD CONSTRAINT `checklist_kriteria_masuk_icu_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_masuk_icu`
  MODIFY COLUMN IF EXISTS `id_observation_p1_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p1_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p1_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p1_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p1_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p1_6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p2_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p2_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p2_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p2_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p2_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p2_6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p2_7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p2_8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p3_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p3_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p3_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_p3_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vital_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vital_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vital_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vital_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vital_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab_6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rad_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rad_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klinis_8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_masuk_isolasi` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_masuk_isolasi_ibfk_1`;

ALTER TABLE `checklist_kriteria_masuk_isolasi` ADD CONSTRAINT `checklist_kriteria_masuk_isolasi_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_masuk_isolasi`
  MODIFY COLUMN IF EXISTS `id_observation_airborne_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_airborne_campak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_airborne_varisela` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_airborne_zoster` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_airborne_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_droplet_covid19` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_droplet_influenza` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_droplet_difteri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_droplet_pertusis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_droplet_meningitis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_droplet_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontak_mdro` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontak_clostridium` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontak_scabies` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontak_luka_drainase` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontak_diare` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontak_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_kontak_erat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_wabah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_mdro` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_lab_rad` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_gejala` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_imuno` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_siap_instruksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_siap_persetujuan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_siap_jaminan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_siap_apd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_siap_cuci_tangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_siap_tekanan_negatif` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_siap_pintu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_keputusan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_isolasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_masuk_nicu` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_masuk_nicu_ibfk_1`;

ALTER TABLE `checklist_kriteria_masuk_nicu` ADD CONSTRAINT `checklist_kriteria_masuk_nicu_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_masuk_nicu`
  MODIFY COLUMN IF EXISTS `id_observation_resp_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prem_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prem_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prem_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neuro_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neuro_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neuro_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_metab_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_metab_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_metab_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_keputusan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_kriteria_masuk_picu` DROP FOREIGN KEY IF EXISTS `checklist_kriteria_masuk_picu_ibfk_1`;

ALTER TABLE `checklist_kriteria_masuk_picu` ADD CONSTRAINT `checklist_kriteria_masuk_picu_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_kriteria_masuk_picu`
  MODIFY COLUMN IF EXISTS `id_observation_umum_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_umum_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_umum_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resp_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neuro_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neuro_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neuro_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neuro_4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bedah_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bedah_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bedah_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_keputusan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_pemberian_fibrinolitik` DROP FOREIGN KEY IF EXISTS `checklist_pemberian_fibrinolitik_ibfk_2`;

ALTER TABLE `checklist_pemberian_fibrinolitik` ADD CONSTRAINT `checklist_pemberian_fibrinolitik_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_pemberian_fibrinolitik`
  MODIFY COLUMN IF EXISTS `id_observation_kontra1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontra10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg_pre` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg_post` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_troponin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_post_operasi` DROP FOREIGN KEY IF EXISTS `checklist_post_operasi_ibfk_2`;

ALTER TABLE `checklist_post_operasi` ADD CONSTRAINT `checklist_post_operasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip_perawat_ok`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_post_operasi` DROP FOREIGN KEY IF EXISTS `checklist_post_operasi_ibfk_3`;

ALTER TABLE `checklist_post_operasi` ADD CONSTRAINT `checklist_post_operasi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip_perawat_anestesi`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_post_operasi` DROP FOREIGN KEY IF EXISTS `checklist_post_operasi_ibfk_4`;

ALTER TABLE `checklist_post_operasi` ADD CONSTRAINT `checklist_post_operasi_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter_anestesi`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_post_operasi` DROP FOREIGN KEY IF EXISTS `checklist_post_operasi_ibfk_5`;

ALTER TABLE `checklist_post_operasi` ADD CONSTRAINT `checklist_post_operasi_ibfk_5` FOREIGN KEY IF NOT EXISTS (`kd_dokter_bedah`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_post_operasi`
  MODIFY COLUMN IF EXISTS `id_observation_sncn` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_bedah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perawat_ok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perawat_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rontgen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ctscan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_infus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kateter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_luka` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_drain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jaringan_pa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `checklist_pre_operasi` DROP FOREIGN KEY IF EXISTS `checklist_pre_operasi_ibfk_2`;

ALTER TABLE `checklist_pre_operasi` ADD CONSTRAINT `checklist_pre_operasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip_petugas_ruangan`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_pre_operasi` DROP FOREIGN KEY IF EXISTS `checklist_pre_operasi_ibfk_3`;

ALTER TABLE `checklist_pre_operasi` ADD CONSTRAINT `checklist_pre_operasi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip_perawat_ok`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_pre_operasi` DROP FOREIGN KEY IF EXISTS `checklist_pre_operasi_ibfk_4`;

ALTER TABLE `checklist_pre_operasi` ADD CONSTRAINT `checklist_pre_operasi_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter_anestesi`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_pre_operasi` DROP FOREIGN KEY IF EXISTS `checklist_pre_operasi_ibfk_5`;

ALTER TABLE `checklist_pre_operasi` ADD CONSTRAINT `checklist_pre_operasi_ibfk_5` FOREIGN KEY IF NOT EXISTS (`kd_dokter_bedah`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `checklist_pre_operasi`
  MODIFY COLUMN IF EXISTS `id_observation_sncn` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_bedah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perawat_ok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_identitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ijin_bedah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ijin_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ijin_transfusi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penandaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rontgen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ctscan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perlengkapan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `dapurdetailpengeluaran` ADD PRIMARY KEY IF NOT EXISTS (`no_keluar`, `kode_brng`) USING BTREE;

ALTER TABLE `dapurdetailpengeluaran` DROP FOREIGN KEY IF EXISTS `dapurdetailpengeluaran_ibfk_3`;

ALTER TABLE `dapurdetailpengeluaran` ADD CONSTRAINT `dapurdetailpengeluaran_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kode_brng`) REFERENCES `dapurbarang` (`kode_brng`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `dapuropname` MODIFY COLUMN IF EXISTS `stok` double NOT NULL AFTER `tanggal`;

ALTER TABLE `dapuropname` MODIFY COLUMN IF EXISTS `real` double NOT NULL AFTER `stok`;

ALTER TABLE `dapuropname` MODIFY COLUMN IF EXISTS `selisih` double NOT NULL AFTER `real`;

ALTER TABLE `dapuropname` MODIFY COLUMN IF EXISTS `lebih` double NOT NULL AFTER `nomihilang`;

ALTER TABLE `dapursuplier` MODIFY COLUMN IF EXISTS `alamat` varchar(100) NULL DEFAULT NULL AFTER `nama_suplier`;

ALTER TABLE `dapursuplier` MODIFY COLUMN IF EXISTS `kota` varchar(50) NULL DEFAULT NULL AFTER `alamat`;

ALTER TABLE `dapursuplier` MODIFY COLUMN IF EXISTS `no_telp` varchar(20) NULL DEFAULT NULL AFTER `kota`;

ALTER TABLE `dapursuplier` MODIFY COLUMN IF EXISTS `nama_bank` varchar(50) NULL DEFAULT NULL AFTER `no_telp`;

ALTER TABLE `data_triase_igdprimer` DROP FOREIGN KEY IF EXISTS `data_triase_igdprimer_ibfk_2`;

ALTER TABLE `data_triase_igdprimer` ADD CONSTRAINT `data_triase_igdprimer_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `data_triase_igdsekunder` DROP FOREIGN KEY IF EXISTS `data_triase_igdsekunder_ibfk_1`;

ALTER TABLE `data_triase_igdsekunder` ADD CONSTRAINT `data_triase_igdsekunder_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `datasuplier` MODIFY COLUMN IF EXISTS `alamat` varchar(100) NULL DEFAULT NULL AFTER `nama_suplier`;

ALTER TABLE `datasuplier` MODIFY COLUMN IF EXISTS `kota` varchar(50) NULL DEFAULT NULL AFTER `alamat`;

ALTER TABLE `datasuplier` MODIFY COLUMN IF EXISTS `no_telp` varchar(20) NULL DEFAULT NULL AFTER `kota`;

ALTER TABLE `datasuplier` MODIFY COLUMN IF EXISTS `nama_bank` varchar(50) NULL DEFAULT NULL AFTER `no_telp`;

ALTER TABLE `detail_beri_diet`
  MODIFY COLUMN IF EXISTS `id_nutritionorder` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `detail_nota_inap` ADD COLUMN IF NOT EXISTS `keterangan` varchar(40) NULL DEFAULT NULL AFTER `besar_bayar`;

ALTER TABLE `detail_nota_jalan` ADD COLUMN IF NOT EXISTS `keterangan` varchar(40) NULL DEFAULT NULL AFTER `besar_bayar`;

ALTER TABLE `detailpiutang` ADD COLUMN IF NOT EXISTS `no_racik` varchar(2) NULL DEFAULT NULL AFTER `aturan_pakai`;

ALTER TABLE `detailpiutang` ADD PRIMARY KEY IF NOT EXISTS (`nota_piutang`, `kode_brng`) USING BTREE;

ALTER TABLE `detailpiutang` DROP CONSTRAINT IF EXISTS `detailpiutang_ibfk_1`;

ALTER TABLE `detailpiutang` MODIFY COLUMN IF EXISTS `nota_piutang` varchar(40) NOT NULL FIRST;

ALTER TABLE `detail_pemberian_obat` ADD COLUMN IF NOT EXISTS `tgl_kadaluarsa` date NULL DEFAULT NULL after `no_faktur`;

CREATE TABLE IF NOT EXISTS `detail_pemberian_obat_selanjutnya`  (
  `tgl_perawatan` date NOT NULL,
  `jam` time NOT NULL,
  `no_rkm_medis` varchar(17) NOT NULL,
  `kode_brng` varchar(15) NOT NULL,
  `tgl_pemberian_selanjutnya` date NULL DEFAULT NULL,
  `total_hari` varchar(100) NULL DEFAULT NULL,
  PRIMARY KEY (`tgl_perawatan`, `jam`, `no_rkm_medis`, `kode_brng`) USING BTREE,
  INDEX `detail_pemberian_obat_selanjutnya_databarang_FK`(`kode_brng`) USING BTREE,
  INDEX `detail_pemberian_obat_selanjutnya_pasien_FK`(`no_rkm_medis`) USING BTREE,
  CONSTRAINT `detail_pemberian_obat_selanjutnya_databarang_FK` FOREIGN KEY (`kode_brng`) REFERENCES `databarang` (`kode_brng`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `detail_pemberian_obat_selanjutnya_pasien_FK` FOREIGN KEY (`no_rkm_medis`) REFERENCES `pasien` (`no_rkm_medis`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `detail_penagihan_piutang` ADD COLUMN IF NOT EXISTS `diskon` double NULL DEFAULT NULL AFTER `sisapiutang`;

ALTER TABLE `detail_pengeluaran_obat_bhp` DROP FOREIGN KEY IF EXISTS `detail_pengeluaran_obat_bhp_ibfk_3`;

ALTER TABLE `detail_pengeluaran_obat_bhp` ADD CONSTRAINT `detail_pengeluaran_obat_bhp_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kode_brng`) REFERENCES `databarang` (`kode_brng`) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE `detail_periksa_lab` DROP INDEX IF EXISTS `nilai`;

ALTER TABLE `detail_periksa_lab` MODIFY COLUMN IF EXISTS `nilai` varchar(700) NOT NULL AFTER `id_template`;

ALTER TABLE `detail_periksa_lab` MODIFY COLUMN IF EXISTS `nilai_rujukan` varchar(700) NOT NULL AFTER `nilai`;

ALTER TABLE `detail_piutang_pasien` ADD INDEX IF NOT EXISTS `detail_piutang_pasien_ibfk_1`(`kd_pj`, `sisapiutang`) USING BTREE;

ALTER TABLE `detailjurnal` ADD INDEX IF NOT EXISTS `detailjurnal_no_jurnal_kd_rek_idx`(`no_jurnal`, `kd_rek`) USING BTREE;

ALTER TABLE `deteksi_dini_corona` DROP FOREIGN KEY IF EXISTS `deteksi_dini_corona_ibfk_2`;

ALTER TABLE `deteksi_dini_corona` ADD CONSTRAINT `deteksi_dini_corona_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `dokter` MODIFY COLUMN IF EXISTS `nm_dokter` varchar(80) NULL DEFAULT NULL AFTER `kd_dokter`;

ALTER TABLE `dokter` MODIFY COLUMN IF EXISTS `almt_tgl` varchar(100) NULL DEFAULT NULL AFTER `agama`;

CREATE TABLE IF NOT EXISTS `dokter_ttdbasah`  (
  `kd_dokter` varchar(20) NOT NULL,
  `gambar_ttd` longblob NULL DEFAULT NULL,
  PRIMARY KEY (`kd_dokter`) USING BTREE,
  CONSTRAINT `dokter_ttdbasah_ibfk_1` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `dpjp_ranap` DROP FOREIGN KEY IF EXISTS `dpjp_ranap_ibfk_2`;

ALTER TABLE `dpjp_ranap` ADD CONSTRAINT `dpjp_ranap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `edukasi_pasien_keluarga_rj` DROP FOREIGN KEY IF EXISTS `edukasi_pasien_keluarga_rj_ibfk_2`;

ALTER TABLE `edukasi_pasien_keluarga_rj` ADD CONSTRAINT `edukasi_pasien_keluarga_rj_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `edukasi_pasien_keluarga_rj`
  MODIFY COLUMN IF EXISTS `id_observation_bicara` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bahasa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penerjemah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_isyarat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cara_belajar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hambatan_belajar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kemampuan_belajar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keyakinan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesediaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `emergency_index` MODIFY COLUMN IF EXISTS `nama_emergency` varchar(200) NULL DEFAULT NULL AFTER `kode_emergency`;

ALTER TABLE `follow_up_dbd` DROP FOREIGN KEY IF EXISTS `follow_up_dbd_ibfk_2`;

ALTER TABLE `follow_up_dbd` ADD CONSTRAINT `follow_up_dbd_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `follow_up_dbd`
  MODIFY COLUMN IF EXISTS `id_observation_hemoglobin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hematokrit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_leokosit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_trombosit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_terapi_cairan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_endoskopi_faring_laring` DROP FOREIGN KEY IF EXISTS `hasil_endoskopi_faring_laring_ibfk_2`;

ALTER TABLE `hasil_endoskopi_faring_laring` ADD CONSTRAINT `hasil_endoskopi_faring_laring_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_endoskopi_faring_laring`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_faring_uvula` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_faring_arkus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_faring_dinding` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_faring_tonsil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_tonsil_lingual` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_valekula` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_sinus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_epiglotis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_arytenoid` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_plika` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_pita_suara` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_rima` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laring_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_saran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_endoskopi_hidung` DROP FOREIGN KEY IF EXISTS `hasil_endoskopi_hidung_ibfk_2`;

ALTER TABLE `hasil_endoskopi_hidung` ADD CONSTRAINT `hasil_endoskopi_hidung_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_endoskopi_hidung`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konka_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konka_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_meatus_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_meatus_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_septum_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_septum_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nasofaring_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nasofaring_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_endoskopi_telinga` DROP FOREIGN KEY IF EXISTS `hasil_endoskopi_telinga_ibfk_2`;

ALTER TABLE `hasil_endoskopi_telinga` ADD CONSTRAINT `hasil_endoskopi_telinga_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_endoskopi_telinga`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bentuk_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bentuk_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intak_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intak_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perforasi_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perforasi_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_mukosa_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_mukosa_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_osikel_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_osikel_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_isthmus_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_isthmus_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_anterior_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_anterior_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_posterior_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kavum_posterior_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_anjuran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_echo` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_echo_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_echo` ADD CONSTRAINT `hasil_pemeriksaan_echo_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_echo`
  MODIFY COLUMN IF EXISTS `id_observation_sistolik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diastolik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontraktilitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dimensi_ruang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_katup` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_analisa_segmental` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_erap` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_echo_pediatrik` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_echo_pediatrik_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_echo_pediatrik` ADD CONSTRAINT `hasil_pemeriksaan_echo_pediatrik_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_echo_pediatrik`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_situs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_av_va` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_drainase` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mitral` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aorta` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tricuspid` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pulmonal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_septum_atrium` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_septum_ventrikal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_arkus_aorta` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_katup_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ruang_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ivds` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ivss` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lvid_dextra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lvid_sinistra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lvpw_dextra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lvpw_sinistra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ejection_fraction` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fraction_shortening` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_doppler` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_saran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_ekg` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_ekg_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_ekg` ADD CONSTRAINT `hasil_pemeriksaan_ekg_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_ekg`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_irama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laju_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gelombang_p` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_interval_pr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_axis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kompleks_qrs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_segmen_st` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gelombang_t` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_oct` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_oct_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_oct` ADD CONSTRAINT `hasil_pemeriksaan_oct_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_oct`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_slit_lamp` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_slit_lamp_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_slit_lamp` ADD CONSTRAINT `hasil_pemeriksaan_slit_lamp_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `hasil_pemeriksaan_treadmill` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_treadmill_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_slit_lamp`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_treadmill` ADD CONSTRAINT `hasil_pemeriksaan_treadmill_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_treadmill`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_protokol` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan_protokol` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td_awal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi_awal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dj_maksimal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_temuan_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kapasitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_interpretasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_usg` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_usg_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_usg` ADD CONSTRAINT `hasil_pemeriksaan_usg_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_usg`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hta` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kantong` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_crl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prestasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ac` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tbj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_plasenta` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_maturitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_air_ketuban` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ick` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kongenital` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sex` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_usg_abdomen` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_usg_abdomen_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_usg_abdomen` ADD CONSTRAINT `hasil_pemeriksaan_usg_abdomen_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_usg_abdomen`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esofagus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_colon` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gaster` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hepar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gall_bladder` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lien` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pancreas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ginjal_dextra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ginjal_sinistra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_usg_gynecologi` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_usg_gynecologi_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_usg_gynecologi` ADD CONSTRAINT `hasil_pemeriksaan_usg_gynecologi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_usg_gynecologi`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_uterus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_parametrium` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ovarium` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_doppler` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_usg_neonatus` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_usg_neonatus_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_usg_neonatus` ADD CONSTRAINT `hasil_pemeriksaan_usg_neonatus_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_usg_neonatus`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vent_sinistra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vent_dextra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_saran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_pemeriksaan_usg_urologi` DROP FOREIGN KEY IF EXISTS `hasil_pemeriksaan_usg_urologi_ibfk_2`;

ALTER TABLE `hasil_pemeriksaan_usg_urologi` ADD CONSTRAINT `hasil_pemeriksaan_usg_urologi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_pemeriksaan_usg_urologi`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kiriman` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ginjal_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ginjal_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vesica` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tambahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_persalinan_tolac`
  MODIFY COLUMN IF EXISTS `id_observation_awitan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_augmentasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ctg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cara` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_indikasi_gagal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kala2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ruptur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perdarahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_transfusi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_histerektomi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_komplikasi_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_luaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hie` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_masuk_nicu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hasil_tindakan_eswl` DROP FOREIGN KEY IF EXISTS `hasil_tindakan_eswl_ibfk_2`;

ALTER TABLE `hasil_tindakan_eswl` ADD CONSTRAINT `hasil_tindakan_eswl_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_tindakan_eswl` DROP FOREIGN KEY IF EXISTS `hasil_tindakan_eswl_ibfk_3`;

ALTER TABLE `hasil_tindakan_eswl` ADD CONSTRAINT `hasil_tindakan_eswl_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hasil_tindakan_eswl`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_selesai` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_analgesik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obat_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_uraian` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_focus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rate` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_power` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_shock` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diintegrasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kekurangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anjungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `hemodialisa` DROP FOREIGN KEY IF EXISTS `hemodialisa_ibfk_3`;

ALTER TABLE `hemodialisa` ADD CONSTRAINT `hemodialisa_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `hemodialisa`
  MODIFY COLUMN IF EXISTS `id_observation_dialisis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penarikan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aliran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ureum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hbsag` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_creatinin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hiv` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hcv` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

CREATE TABLE IF NOT EXISTS `idrg_diagnosa_pasien_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `kode_icd10` varchar(7) NOT NULL,
  `urut` int(10) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_sep`, `kode_icd10`) USING BTREE,
  INDEX `idrg_dx_smc_icd10_im`(`kode_icd10`) USING BTREE,
  CONSTRAINT `idrg_diagnosa_pasien_smc_ibfk_1` FOREIGN KEY (`kode_icd10`) REFERENCES `idrg_referensi_icd10_smc` (`code1`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `idrg_dx_smc_no_sep` FOREIGN KEY (`no_sep`) REFERENCES `bridging_sep` (`no_sep`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `idrg_grouping_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `mdc_number` varchar(4) NOT NULL,
  `mdc_description` varchar(150) NULL DEFAULT NULL,
  `drg_code` varchar(10) NOT NULL,
  `drg_description` varchar(250) NULL DEFAULT NULL,
  `kelas_rs` varchar(3) DEFAULT NULL,
  `cost_weight` double DEFAULT NULL,
  `kris_cost_weight` double DEFAULT NULL,
  `sub_acute_weight` double DEFAULT NULL,
  `chronic_weight` double DEFAULT NULL,
  `total_cost_weight` double DEFAULT NULL,
  `nbr` double DEFAULT NULL,
  `topup_weight` double DEFAULT NULL,
  `top_up` enum('Tidak Ada','Belum','Sudah') NOT NULL DEFAULT 'Tidak Ada',
  PRIMARY KEY (`no_sep`) USING BTREE,
  CONSTRAINT `idrg_grouping_smc_bridging_sep_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `inacbg_klaim_baru2` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `idrg_grouping_topup_pilihan_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `code` varchar(10) NOT NULL,
  `description` varchar(100) NULL DEFAULT NULL,
  `type` varchar(50) NULL DEFAULT NULL,
  `qty` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `weight` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_sep`, `code`) USING BTREE,
  CONSTRAINT `idrg_grouping_topup_pilihan_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `idrg_grouping_smc` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `idrg_grouping_topup_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `code` varchar(10) NOT NULL,
  `description` varchar(100) NULL DEFAULT NULL,
  `type` varchar(50) NULL DEFAULT NULL,
  `qty` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `weight` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_sep`, `code`) USING BTREE,
  CONSTRAINT `idrg_grouping_topup_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `idrg_grouping_smc` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `idrg_klaim_final_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `nik` varchar(30) NOT NULL,
  PRIMARY KEY (`no_sep`) USING BTREE,
  CONSTRAINT `idrg_klaim_final_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `idrg_grouping_smc` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `idrg_prosedur_pasien_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `kode_icd9` varchar(7) NOT NULL,
  `multiplicity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `urut` int(10) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_sep`, `kode_icd9`, `urut`) USING BTREE,
  INDEX `idrg_pc_smc_icd9cm_im`(`kode_icd9`) USING BTREE,
  CONSTRAINT `idrg_pc_smc_no_sep` FOREIGN KEY (`no_sep`) REFERENCES `bridging_sep` (`no_sep`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `idrg_referensi_icd9cm_smc`  (
  `code1` varchar(7) NOT NULL,
  `code2` varchar(7) NOT NULL DEFAULT '',
  `deskripsi` varchar(300) NOT NULL DEFAULT '',
  `validcode` enum('0','1') NOT NULL DEFAULT '0',
  `im` enum('0','1') NOT NULL DEFAULT '0',
  PRIMARY KEY (`code1`) USING BTREE,
  INDEX `eklaim_icd9cm_smc_ibfk_1`(`code1`, `deskripsi`) USING BTREE,
  INDEX `eklaim_icd9cm_smc_ibfk_2`(`validcode`, `im`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `idrg_referensi_icd10_smc`  (
  `code1` varchar(7) NOT NULL,
  `code2` varchar(7) NOT NULL DEFAULT '',
  `deskripsi` varchar(300) NOT NULL DEFAULT '',
  `validcode` enum('0','1') NOT NULL DEFAULT '0',
  `accpdx` enum('Y','N') NOT NULL DEFAULT 'N',
  `asterisk` enum('0','1') NOT NULL DEFAULT '0',
  `im` enum('0','1') NOT NULL DEFAULT '0',
  PRIMARY KEY (`code1`) USING BTREE,
  INDEX `eklaim_icd10_smc_ibfk_1`(`code1`, `deskripsi`) USING BTREE,
  INDEX `eklaim_icd10_smc_ibfk_2`(`validcode`, `accpdx`, `asterisk`, `im`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_cetak_klaim`  (
  `no_sep` varchar(40) NOT NULL,
  `path` varchar(100) NULL DEFAULT NULL,
  `kirim_ke_dc` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`no_sep`) USING BTREE,
  CONSTRAINT `inacbg_cetak_klaim_bridging_sep_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `inacbg_data_terkirim2` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_data_klaim_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `nomor_kartu` varchar(20) NOT NULL,
  `tgl_masuk` datetime NOT NULL,
  `tgl_pulang` datetime NOT NULL,
  `cara_masuk` enum('gp','hosp-trans','mp','outp','inp','emd','born','nursing','psych','rehab','other') NOT NULL,
  `jenis_rawat` enum('1','2','3') NOT NULL,
  `kelas_rawat` enum('1','2','3') NOT NULL,
  `adl_sub_acute` varchar(2) NOT NULL DEFAULT '',
  `adl_chronic` varchar(2) NOT NULL DEFAULT '',
  `icu_indicator` enum('','0','1') NOT NULL DEFAULT '',
  `icu_los` varchar(2) NOT NULL DEFAULT '',
  `ventilator_hour` varchar(2) NOT NULL DEFAULT '',
  `upgrade_class_ind` enum('','0','1') NOT NULL DEFAULT '',
  `upgrade_class_class` enum('','kelas_2','kelas_1','vip','vvip') NOT NULL DEFAULT '',
  `upgrade_class_los` varchar(2) NOT NULL DEFAULT '',
  `upgrade_class_payor` enum('','peserta','pemberi_kerja','asuransi_tambahan') NOT NULL DEFAULT '',
  `add_payment_pct` int(10) unsigned DEFAULT NULL,
  `birth_weight` varchar(10) NOT NULL DEFAULT '',
  `sistole` varchar(4) NOT NULL,
  `diastole` varchar(4) NOT NULL,
  `discharge_status` enum('1','2','3','4','5') NOT NULL,
  `dializer_single_use` enum('','0','1') NOT NULL DEFAULT '',
  `kantong_darah` varchar(5) NOT NULL DEFAULT '',
  `alteplase_ind` enum('','0','1') NOT NULL DEFAULT '',
  `menit_1_appearance` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_1_pulse` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_1_grimace` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_1_activity` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_1_respiration` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_5_appearance` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_5_pulse` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_5_grimace` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_5_activity` enum('','0','1','2') NOT NULL DEFAULT '',
  `menit_5_respiration` enum('','0','1','2') NOT NULL DEFAULT '',
  `usia_kehamilan` varchar(3) NOT NULL DEFAULT '',
  `gravida` varchar(3) NOT NULL DEFAULT '',
  `partus` varchar(3) NOT NULL DEFAULT '',
  `abortus` varchar(3) NOT NULL DEFAULT '',
  `onset_kontraksi` enum('','spontan','induksi','non_spontan_non_induksi') NOT NULL DEFAULT '',
  `tarif_poli_eks` varchar(10) NOT NULL DEFAULT '',
  `nama_dokter` varchar(150) NOT NULL,
  `kode_tarif` varchar(3) NOT NULL,
  `payor_id` varchar(3) NOT NULL DEFAULT '',
  `payor_cd` varchar(10) NOT NULL DEFAULT '',
  `cob_cd` varchar(10) NOT NULL DEFAULT '',
  PRIMARY KEY (`no_sep`) USING BTREE,
  CONSTRAINT `inacbg_data_klaim_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `inacbg_klaim_baru2` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX `tgl_masuk`(`tgl_masuk`) USING BTREE,
  INDEX `tgl_pulang`(`tgl_pulang`) USING BTREE,
  INDEX `nama_dokter`(`nama_dokter`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_data_klaim_persalinan_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `delivery_sequence` tinyint(3) UNSIGNED NOT NULL,
  `delivery_method` enum('Vaginal','SC') NULL DEFAULT NULL,
  `delivery_date` date NULL DEFAULT NULL,
  `delivery_time` time NULL DEFAULT NULL,
  `letak_janin` enum('Kepala','Sungsang','Lintang') NULL DEFAULT NULL,
  `kondisi` enum('Hidup','Meninggal') NULL DEFAULT NULL,
  `use_manual` enum('0. Tidak','1. Ya') NULL DEFAULT NULL,
  `use_forcep` enum('0. Tidak','1. Ya') NULL DEFAULT NULL,
  `use_vacuum` enum('0. Tidak','1. Ya') NULL DEFAULT NULL,
  `shk_spesimen_ambil` enum('Tidak','Ya') NULL DEFAULT NULL,
  `shk_lokasi` enum('','Tumit','Vena') NULL DEFAULT NULL,
  `shk_spesimen_date` date NULL DEFAULT NULL,
  `shk_spesimen_time` time NULL DEFAULT NULL,
  `shk_alasan` enum('','Tidak dapat dilakukan','Akses sulit') NULL DEFAULT NULL,
  PRIMARY KEY (`no_sep`, `delivery_sequence`) USING BTREE,
  CONSTRAINT `inacbg_data_klaim_persalinan_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `bridging_sep` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_data_klaim_tarif_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `tarif_rs` varchar(30) NOT NULL,
  `nilai` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_sep`, `tarif_rs`) USING BTREE,
  CONSTRAINT `inacbg_data_klaim_tarif_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `inacbg_data_klaim_smc` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_diagnosa_pasien_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `kode_icd10` varchar(7) NOT NULL,
  `deskripsi` varchar(250) NULL DEFAULT NULL,
  `urut` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `keterangan` varchar(100) NULL DEFAULT NULL,
  `locked` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_sep`, `kode_icd10`) USING BTREE,
  INDEX `idrg_dx_smc_icd10_im`(`kode_icd10`) USING BTREE,
  CONSTRAINT `inacbg_dx_smc_no_sep` FOREIGN KEY (`no_sep`) REFERENCES `bridging_sep` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_grouping_stage2_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `cmg_code` varchar(10) NOT NULL,
  `cmg_description` varchar(100) NULL DEFAULT NULL,
  `cmg_type` varchar(50) NULL DEFAULT NULL,
  `tariff` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_sep`, `cmg_code`) USING BTREE,
  CONSTRAINT `inacbg_grouping_stage2_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `inacbg_grouping_stage12` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `inacbg_grouping_stage12` ADD COLUMN IF NOT EXISTS `top_up` enum('Tidak Ada','Belum','Sudah') NOT NULL DEFAULT 'Tidak Ada' AFTER `tarif`;

CREATE TABLE IF NOT EXISTS `inacbg_klaim_final_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `nik` varchar(30) NOT NULL,
  PRIMARY KEY (`no_sep`) USING BTREE,
  CONSTRAINT `inacbg_klaim_final_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `inacbg_grouping_stage12` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_pasien_tb_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `no_rkm_medis` varchar(15) NOT NULL,
  `no_sitb` varchar(30) NOT NULL,
  `status_validasi` varchar(80) NULL DEFAULT NULL,
  PRIMARY KEY (`no_sep`) USING BTREE,
  INDEX `inacbg_pasien_tb_smc_ibfk_2`(`no_rkm_medis`) USING BTREE,
  CONSTRAINT `inacbg_pasien_tb_smc_ibfk_1` FOREIGN KEY (`no_sep`) REFERENCES `bridging_sep` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `inacbg_pasien_tb_smc_ibfk_2` FOREIGN KEY (`no_rkm_medis`) REFERENCES `pasien` (`no_rkm_medis`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_prosedur_pasien_smc`  (
  `no_sep` varchar(40) NOT NULL,
  `kode_icd9` varchar(7) NOT NULL,
  `deskripsi` varchar(250) NULL DEFAULT NULL,
  `urut` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `keterangan` varchar(100) NULL DEFAULT NULL,
  `locked` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_sep`, `kode_icd9`) USING BTREE,
  INDEX `idrg_pc_smc_icd9cm_im`(`kode_icd9`) USING BTREE,
  CONSTRAINT `inacbg_pc_smc_no_sep` FOREIGN KEY (`no_sep`) REFERENCES `bridging_sep` (`no_sep`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_referensi_icd9cm_smc`  (
  `code1` varchar(7) NOT NULL,
  `code2` varchar(7) NOT NULL DEFAULT '',
  `deskripsi` varchar(300) NOT NULL DEFAULT '',
  `validcode` enum('0','1') NOT NULL DEFAULT '0',
  PRIMARY KEY (`code1`) USING BTREE,
  INDEX `eklaim_icd9cm_smc_ibfk_1`(`code1`, `deskripsi`) USING BTREE,
  INDEX `eklaim_icd9cm_smc_ibfk_2`(`validcode`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `inacbg_referensi_icd10_smc`  (
  `code1` varchar(7) NOT NULL,
  `code2` varchar(7) NOT NULL DEFAULT '',
  `deskripsi` varchar(300) NOT NULL DEFAULT '',
  `validcode` enum('0','1') NOT NULL DEFAULT '0',
  PRIMARY KEY (`code1`) USING BTREE,
  INDEX `eklaim_icd10_smc_ibfk_1`(`code1`, `deskripsi`) USING BTREE,
  INDEX `eklaim_icd10_smc_ibfk_2`(`validcode`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `industrifarmasi` MODIFY COLUMN IF EXISTS `alamat` varchar(200) NULL DEFAULT NULL AFTER `nama_industri`;

ALTER TABLE `industrifarmasi` MODIFY COLUMN IF EXISTS `kota` varchar(30) NULL DEFAULT NULL AFTER `alamat`;

ALTER TABLE `insiden_keselamatan_pasien` DROP FOREIGN KEY IF EXISTS `insiden_keselamatan_pasien_ibfk_3`;

ALTER TABLE `insiden_keselamatan_pasien` ADD CONSTRAINT `insiden_keselamatan_pasien_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `intervensi_nyeri_farmakologi` DROP FOREIGN KEY IF EXISTS `intervensi_nyeri_farmakologi_ibfk_2`;

ALTER TABLE `intervensi_nyeri_farmakologi` ADD CONSTRAINT `intervensi_nyeri_farmakologi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `intervensi_nyeri_farmakologi`
  MODIFY COLUMN IF EXISTS `id_observation_intervensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `intervensi_nyeri_nonfarmakologi` DROP FOREIGN KEY IF EXISTS `intervensi_nyeri_nonfarmakologi_ibfk_2`;

ALTER TABLE `intervensi_nyeri_nonfarmakologi` ADD CONSTRAINT `intervensi_nyeri_nonfarmakologi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `intervensi_nyeri_nonfarmakologi`
  MODIFY COLUMN IF EXISTS `id_observation_intervensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `ipsrsdetailpengeluaran` ADD PRIMARY KEY IF NOT EXISTS (`no_keluar`, `kode_brng`) USING BTREE;

ALTER TABLE `ipsrsdetailpengeluaran` DROP FOREIGN KEY IF EXISTS `ipsrsdetailpengeluaran_ibfk_4`;

ALTER TABLE `ipsrsdetailpengeluaran` ADD CONSTRAINT `ipsrsdetailpengeluaran_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kode_brng`) REFERENCES `ipsrsbarang` (`kode_brng`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `ipsrsopname` MODIFY COLUMN IF EXISTS `stok` double NOT NULL AFTER `tanggal`;

ALTER TABLE `ipsrsopname` MODIFY COLUMN IF EXISTS `real` double NOT NULL AFTER `stok`;

ALTER TABLE `ipsrsopname` MODIFY COLUMN IF EXISTS `selisih` double NOT NULL AFTER `real`;

ALTER TABLE `ipsrsopname` MODIFY COLUMN IF EXISTS `lebih` double NOT NULL AFTER `nomihilang`;

ALTER TABLE `ipsrssuplier` MODIFY COLUMN IF EXISTS `alamat` varchar(100) NULL DEFAULT NULL AFTER `nama_suplier`;

ALTER TABLE `ipsrssuplier` MODIFY COLUMN IF EXISTS `kota` varchar(50) NULL DEFAULT NULL AFTER `alamat`;

ALTER TABLE `ipsrssuplier` MODIFY COLUMN IF EXISTS `no_telp` varchar(20) NULL DEFAULT NULL AFTER `kota`;

ALTER TABLE `ipsrssuplier` MODIFY COLUMN IF EXISTS `nama_bank` varchar(50) NULL DEFAULT NULL AFTER `no_telp`;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h1` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h2` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h3` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h4` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h5` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h6` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h7` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h8` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h9` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h10` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h11` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h12` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h13` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h14` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h15` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h16` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h17` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h18` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h19` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h20` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h21` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h22` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h23` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h24` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h25` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h26` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h27` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h28` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h29` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h30` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_pegawai` MODIFY COLUMN IF EXISTS `h31` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

CREATE TABLE IF NOT EXISTS `jadwal_pegawai_smc`  (
  `id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `kode_shift` varchar(5) NOT NULL,
  PRIMARY KEY (`id`, `tanggal`) USING BTREE,
  INDEX `kode_shift`(`kode_shift`) USING BTREE,
  INDEX `tanggal`(`tanggal`) USING BTREE,
  CONSTRAINT `jadwal_pegawai_smc_ibfk_1` FOREIGN KEY (`id`) REFERENCES `pegawai` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h1` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h2` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h3` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h4` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h5` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h6` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h7` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h8` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h9` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h10` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h11` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h12` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h13` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h14` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h15` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h16` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h17` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h18` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h19` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h20` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h21` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h22` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h23` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h24` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h25` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h26` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h27` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h28` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h29` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h30` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jadwal_tambahan` MODIFY COLUMN IF EXISTS `h31` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', '', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

CREATE TABLE IF NOT EXISTS `jadwal_tambahan_smc`  (
  `id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `kode_shift` varchar(5) NOT NULL,
  PRIMARY KEY (`id`, `tanggal`) USING BTREE,
  INDEX `kode_shift`(`kode_shift`) USING BTREE,
  INDEX `tanggal`(`tanggal`) USING BTREE,
  CONSTRAINT `jadwal_tambahan_smc_ibfk_1` FOREIGN KEY (`id`) REFERENCES `pegawai` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `jam_jaga` MODIFY COLUMN IF EXISTS `shift` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `jam_masuk` MODIFY COLUMN IF EXISTS `shift` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

CREATE TABLE IF NOT EXISTS `jam_masuk_smc`  (
  `kode_shift` varchar(5) NOT NULL,
  `nama_shift` varchar(50) NOT NULL,
  `jam_masuk` time NOT NULL DEFAULT '00:00:00',
  `jam_pulang` time NOT NULL DEFAULT '00:00:00',
  PRIMARY KEY (`kode_shift`) USING BTREE,
  INDEX `nama_shift`(`nama_shift`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `jadwal_pegawai_smc` ADD CONSTRAINT `jadwal_pegawai_smc_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kode_shift`) REFERENCES `jam_masuk_smc` (`kode_shift`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `jadwal_tambahan_smc` ADD CONSTRAINT `jadwal_tambahan_smc_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kode_shift`) REFERENCES `jam_masuk_smc` (`kode_shift`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `jawaban_konsultasi_medik`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_jawaban` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `jawaban_konsultasi_perawat`
  MODIFY COLUMN IF EXISTS `id_careplan_instruksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `jawaban_pio_apoteker` DROP FOREIGN KEY IF EXISTS `jawaban_pio_apoteker_ibfk_1`;

ALTER TABLE `jawaban_pio_apoteker` ADD CONSTRAINT `jawaban_pio_apoteker_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `jawaban_pio_apoteker`
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_pertanyaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_jawaban` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `jns_perawatan_inap` MODIFY COLUMN IF EXISTS `nm_perawatan` varchar(200) NULL DEFAULT NULL AFTER `kd_jenis_prw`;

CREATE TABLE IF NOT EXISTS `jns_perawatan_radiologi_modality_smc`  (
  `kd_jenis_prw` varchar(15) NOT NULL,
  `modality` varchar(16) NOT NULL,
  PRIMARY KEY (`kd_jenis_prw`) USING BTREE,
  INDEX `jns_perawatan_radiologi_modality_smc_ibfk_1`(`modality`) USING BTREE,
  CONSTRAINT `jns_perawatan_radiologi_modality_smc_ibfk_2` FOREIGN KEY (`kd_jenis_prw`) REFERENCES `jns_perawatan_radiologi` (`kd_jenis_prw`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `jurnal` DROP INDEX IF EXISTS `no_jurnal`;

ALTER TABLE `konseling_farmasi` DROP FOREIGN KEY IF EXISTS `konseling_farmasi_ibfk_2`;

ALTER TABLE `konseling_farmasi` ADD CONSTRAINT `konseling_farmasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `konseling_farmasi`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `konsultasi_medik` DROP FOREIGN KEY IF EXISTS `konsultasi_medik_ibfk_2`;

ALTER TABLE `konsultasi_medik` ADD CONSTRAINT `konsultasi_medik_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `konsultasi_medik` DROP FOREIGN KEY IF EXISTS `konsultasi_medik_ibfk_3`;

ALTER TABLE `konsultasi_medik` ADD CONSTRAINT `konsultasi_medik_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter_dikonsuli`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `konsultasi_medik`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_kerja` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_procedure` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_service_request` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `konsultasi_perawat` DROP FOREIGN KEY IF EXISTS `konsultasi_perawat_ibfk_2`;

ALTER TABLE `konsultasi_perawat` ADD CONSTRAINT `konsultasi_perawat_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `konsultasi_perawat` DROP FOREIGN KEY IF EXISTS `konsultasi_perawat_ibfk_3`;

ALTER TABLE `konsultasi_perawat` ADD CONSTRAINT `konsultasi_perawat_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter_dikonsuli`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `konsultasi_perawat`
  MODIFY COLUMN IF EXISTS `id_procedure` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_service_request` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `laporan_anestesi` DROP FOREIGN KEY IF EXISTS `laporan_anestesi_ibfk_1`;

ALTER TABLE `laporan_anestesi` ADD CONSTRAINT `laporan_anestesi_ibfk_1` FOREIGN KEY IF NOT EXISTS (`operator1`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_anestesi` DROP FOREIGN KEY IF EXISTS `laporan_anestesi_ibfk_2`;

ALTER TABLE `laporan_anestesi` ADD CONSTRAINT `laporan_anestesi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`operator2`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_anestesi` DROP FOREIGN KEY IF EXISTS `laporan_anestesi_ibfk_3`;

ALTER TABLE `laporan_anestesi` ADD CONSTRAINT `laporan_anestesi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`dokter_anestesi`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_anestesi` DROP FOREIGN KEY IF EXISTS `laporan_anestesi_ibfk_4`;

ALTER TABLE `laporan_anestesi` ADD CONSTRAINT `laporan_anestesi_ibfk_4` FOREIGN KEY IF NOT EXISTS (`asisten_operator`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_anestesi` DROP FOREIGN KEY IF EXISTS `laporan_anestesi_ibfk_5`;

ALTER TABLE `laporan_anestesi` ADD CONSTRAINT `laporan_anestesi_ibfk_5` FOREIGN KEY IF NOT EXISTS (`penata_anestesi`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_anestesi` DROP FOREIGN KEY IF EXISTS `laporan_anestesi_ibfk_6`;

ALTER TABLE `laporan_anestesi` ADD CONSTRAINT `laporan_anestesi_ibfk_6` FOREIGN KEY IF NOT EXISTS (`onloop`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_anestesi` DROP FOREIGN KEY IF EXISTS `laporan_anestesi_ibfk_7`;

ALTER TABLE `laporan_anestesi` ADD CONSTRAINT `laporan_anestesi_ibfk_7` FOREIGN KEY IF NOT EXISTS (`nip_recovery_room`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_operasi`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_preop` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_postop` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jaringan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_implan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_selesai` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laporan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `laporan_reaksi_transfusi`
  MODIFY COLUMN IF EXISTS `id_observation_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_indikasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_komponen_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_volume` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nokantong` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jenis_reaksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penanganan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `laporan_tindakan` ADD COLUMN IF NOT EXISTS `waktu_selesai` datetime NULL DEFAULT NULL AFTER `kesimpulan`;

ALTER TABLE `laporan_tindakan` DROP FOREIGN KEY IF EXISTS `laporan_tindakan_ibfk_2`;

ALTER TABLE `laporan_tindakan` ADD CONSTRAINT `laporan_tindakan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_tindakan` DROP FOREIGN KEY IF EXISTS `laporan_tindakan_ibfk_3`;

ALTER TABLE `laporan_tindakan` ADD CONSTRAINT `laporan_tindakan_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `laporan_tindakan`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_pra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_pasca` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_uraian` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `layanan_kedokteran_fisik_rehabilitasi` DROP FOREIGN KEY IF EXISTS `layanan_kedokteran_fisik_rehabilitasi_ibfk_2`;

ALTER TABLE `layanan_kedokteran_fisik_rehabilitasi` ADD CONSTRAINT `layanan_kedokteran_fisik_rehabilitasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `layanan_kedokteran_fisik_rehabilitasi`
  MODIFY COLUMN IF EXISTS `id_observation_pendamping` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anamnesa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_medis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_fungsi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tatalaksana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_anjuran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suspek_penyakit_kerja` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_program` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `layanan_program_kfr` DROP FOREIGN KEY IF EXISTS `layanan_program_kfr_ibfk_3`;

ALTER TABLE `layanan_program_kfr` ADD CONSTRAINT `layanan_program_kfr_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `layanan_program_kfr`
  MODIFY COLUMN IF EXISTS `id_observation_layanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_program` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

CREATE TABLE IF NOT EXISTS `lis_orderlab`  (
  `vendor` varchar(20) NOT NULL,
  `noorder` varchar(20) NOT NULL,
  `nolab` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`vendor`, `noorder`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `lis_request_response`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `vendor` varchar(20) NOT NULL DEFAULT '',
  `noorder` varchar(20) NULL DEFAULT NULL,
  `url` varchar(255) NULL DEFAULT NULL,
  `method` varchar(15) NULL DEFAULT NULL,
  `request` text NULL DEFAULT NULL,
  `code` varchar(5) NULL DEFAULT NULL,
  `response` text NULL DEFAULT NULL,
  `pengirim` varchar(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `vendor_noorder`(`vendor`, `noorder`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `maping_dokter_dpjpvclaim` MODIFY COLUMN IF EXISTS `nm_dokter_bpjs` varchar(100) NULL DEFAULT NULL AFTER `kd_dokter_bpjs`;

ALTER TABLE `maping_dokter_dpjpvclaim` ADD UNIQUE INDEX IF NOT EXISTS `maping_dokter_dpjpvclaim_unique`(`kd_dokter_bpjs`) USING BTREE;

ALTER TABLE `maping_obat_apotek_bpjs` ADD COLUMN IF NOT EXISTS `harga` double NOT NULL DEFAULT 0 AFTER `nama_brng_apotek_bpjs`;

ALTER TABLE `maping_obat_apotek_bpjs` ADD COLUMN IF NOT EXISTS `restriksi` varchar(255) NULL DEFAULT NULL AFTER `harga`;

ALTER TABLE `maping_obat_apotek_bpjs` MODIFY COLUMN IF EXISTS `nama_brng_apotek_bpjs` varchar(200) NULL DEFAULT NULL AFTER `kode_brng_apotek_bpjs`;

ALTER TABLE `maping_poli_bpjs` DROP INDEX IF EXISTS `kd_poli_bpjs`;

CREATE TABLE IF NOT EXISTS `mapping_pemeriksaan_labpk`  (
  `id_pemeriksaan` int(10) UNSIGNED NOT NULL,
  `id_template` int(11) NOT NULL,
  PRIMARY KEY (`id_pemeriksaan`, `id_template`) USING BTREE,
  INDEX `id_template`(`id_template`) USING BTREE,
  CONSTRAINT `mapping_pemeriksaan_labpk_ibfk_1` FOREIGN KEY (`id_pemeriksaan`) REFERENCES `pemeriksaan_labpk` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `mapping_pemeriksaan_labpk_ibfk_2` FOREIGN KEY (`id_template`) REFERENCES `template_laboratorium` (`id_template`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `mapping_pin_pegawai_smc`  (
  `pin` varchar(10) NOT NULL,
  `id` int(11) NOT NULL,
  PRIMARY KEY (`pin`) USING BTREE,
  INDEX `id`(`id`) USING BTREE,
  CONSTRAINT `mapping_pin_pegawai_smc_ibfk_1` FOREIGN KEY (`id`) REFERENCES `pegawai` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `mapping_user_bridginglab`  (
  `nip` varchar(20) NOT NULL,
  `username` varchar(100) NOT NULL,
  `vendor` varchar(100) NOT NULL,
  PRIMARY KEY (`nip`, `username`, `vendor`) USING BTREE,
  CONSTRAINT `mapping_user_bridginglab_petugas_fk` FOREIGN KEY (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `master_berkas_digital` ADD COLUMN IF NOT EXISTS `include_kompilasi_berkas` tinyint(1) NOT NULL DEFAULT 1 AFTER `nama`;

ALTER TABLE `monitoring_asuhan_gizi` DROP FOREIGN KEY IF EXISTS `monitoring_asuhan_gizi_ibfk_2`;

ALTER TABLE `monitoring_asuhan_gizi` ADD CONSTRAINT `monitoring_asuhan_gizi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `monitoring_asuhan_gizi`
  MODIFY COLUMN IF EXISTS `id_careplan_monitoring` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `monitoring_efek_samping_obat` DROP FOREIGN KEY IF EXISTS `monitoring_efek_samping_obat_ibfk_2`;

ALTER TABLE `monitoring_efek_samping_obat` ADD CONSTRAINT `monitoring_efek_samping_obat_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `monitoring_reaksi_tranfusi` DROP FOREIGN KEY IF EXISTS `monitoring_reaksi_tranfusi_ibfk_2`;

ALTER TABLE `monitoring_reaksi_tranfusi` ADD CONSTRAINT `monitoring_reaksi_tranfusi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `monitoring_reaksi_tranfusi`
  MODIFY COLUMN IF EXISTS `id_observation_produk_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_no_kantong` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokasi_insersi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jenis_reaksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `monitoring_tolac`
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pembukaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tanda_bahaya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `mpp_evaluasi` DROP FOREIGN KEY IF EXISTS `mpp_evaluasi_ibfk_2`;

ALTER TABLE `mpp_evaluasi` ADD CONSTRAINT `mpp_evaluasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `mpp_evaluasi` DROP FOREIGN KEY IF EXISTS `mpp_evaluasi_ibfk_3`;

ALTER TABLE `mpp_evaluasi` ADD CONSTRAINT `mpp_evaluasi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `mpp_evaluasi` DROP FOREIGN KEY IF EXISTS `mpp_evaluasi_ibfk_4`;

ALTER TABLE `mpp_evaluasi` ADD CONSTRAINT `mpp_evaluasi_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_konsulan`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `mpp_evaluasi_catatan` DROP FOREIGN KEY IF EXISTS `mpp_evaluasi_catatan_ibfk_2`;

ALTER TABLE `mpp_evaluasi_catatan` ADD CONSTRAINT `mpp_evaluasi_catatan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `mpp_skrining` DROP FOREIGN KEY IF EXISTS `mpp_skrining_ibfk_2`;

ALTER TABLE `mpp_skrining` ADD CONSTRAINT `mpp_skrining_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `obat_racikan` ADD COLUMN IF NOT EXISTS `tgl_kadaluarsa` date NULL DEFAULT NULL after `keterangan`;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_32`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_32` FOREIGN KEY IF NOT EXISTS (`operator1`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_33`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_33` FOREIGN KEY IF NOT EXISTS (`operator2`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_34`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_34` FOREIGN KEY IF NOT EXISTS (`operator3`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_35`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_35` FOREIGN KEY IF NOT EXISTS (`asisten_operator1`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_36`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_36` FOREIGN KEY IF NOT EXISTS (`asisten_operator2`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_37`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_37` FOREIGN KEY IF NOT EXISTS (`instrumen`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_38`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_38` FOREIGN KEY IF NOT EXISTS (`dokter_anak`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_39`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_39` FOREIGN KEY IF NOT EXISTS (`perawaat_resusitas`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_41`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_41` FOREIGN KEY IF NOT EXISTS (`asisten_anestesi`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_42`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_42` FOREIGN KEY IF NOT EXISTS (`bidan`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_43`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_43` FOREIGN KEY IF NOT EXISTS (`perawat_luar`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_45`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_45` FOREIGN KEY IF NOT EXISTS (`bidan2`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_46`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_46` FOREIGN KEY IF NOT EXISTS (`bidan3`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_47`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_47` FOREIGN KEY IF NOT EXISTS (`omloop`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_48`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_48` FOREIGN KEY IF NOT EXISTS (`omloop2`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_49`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_49` FOREIGN KEY IF NOT EXISTS (`omloop3`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_50`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_50` FOREIGN KEY IF NOT EXISTS (`dokter_pjanak`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_51`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_51` FOREIGN KEY IF NOT EXISTS (`dokter_umum`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_52`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_52` FOREIGN KEY IF NOT EXISTS (`asisten_operator3`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_53`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_53` FOREIGN KEY IF NOT EXISTS (`asisten_anestesi2`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_54`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_54` FOREIGN KEY IF NOT EXISTS (`omloop4`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `operasi` DROP FOREIGN KEY IF EXISTS `operasi_ibfk_55`;

ALTER TABLE `operasi` ADD CONSTRAINT `operasi_ibfk_55` FOREIGN KEY IF NOT EXISTS (`omloop5`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pasien` MODIFY COLUMN IF EXISTS `nm_pasien` varchar(60) NULL DEFAULT NULL AFTER `no_rkm_medis`;

ALTER TABLE `pasien` MODIFY COLUMN IF EXISTS `tmp_lahir` varchar(30) NULL DEFAULT NULL AFTER `jk`;

ALTER TABLE `pasien` MODIFY COLUMN IF EXISTS `nm_ibu` varchar(60) NOT NULL AFTER `tgl_lahir`;

ALTER TABLE `pasien` ADD INDEX IF NOT EXISTS `tgl_daftar`(`tgl_daftar`) USING BTREE;

ALTER TABLE `pasien` ADD INDEX IF NOT EXISTS `tgl_lahir`(`tgl_lahir`) USING BTREE;

ALTER TABLE `pasien_bayi` DROP FOREIGN KEY IF EXISTS `pasien_bayi_ibfk_2`;

ALTER TABLE `pasien_bayi` ADD CONSTRAINT `pasien_bayi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`penolong`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS `pasien_bayi_gambar_smc`  (
  `no_rkm_medis` varchar(15) NOT NULL,
  `photo` varchar(500) NOT NULL,
  PRIMARY KEY (`no_rkm_medis`) USING BTREE,
  CONSTRAINT `pasien_bayi_gambar_smc_ibfk_1` FOREIGN KEY (`no_rkm_medis`) REFERENCES `pasien_bayi` (`no_rkm_medis`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `pegawai` ADD COLUMN IF NOT EXISTS `agama` varchar(12) NULL DEFAULT NULL AFTER `no_ktp`;

ALTER TABLE `pegawai` MODIFY COLUMN IF EXISTS `nama` varchar(100) NOT NULL AFTER `nik`;

ALTER TABLE `pegawai` MODIFY COLUMN IF EXISTS `alamat` varchar(150) NOT NULL AFTER `tgl_lahir`;

ALTER TABLE `pelaksanaan_informasi_edukasi` DROP FOREIGN KEY IF EXISTS `pelaksanaan_informasi_edukasi_ibfk_2`;

ALTER TABLE `pelaksanaan_informasi_edukasi` ADD CONSTRAINT `pelaksanaan_informasi_edukasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pemantauan_ews_neonatus` DROP FOREIGN KEY IF EXISTS `pemantauan_ews_neonatus_ibfk_1`;

ALTER TABLE `pemantauan_ews_neonatus` ADD CONSTRAINT `pemantauan_ews_neonatus_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pemantauan_ews_neonatus`
  MODIFY COLUMN IF EXISTS `id_observation_pernapasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_saturasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_o2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_retraksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_crt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_warna` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_code_blue` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pemantauan_meows_obstetri` DROP FOREIGN KEY IF EXISTS `pemantauan_meows_obstetri_ibfk_1`;

ALTER TABLE `pemantauan_meows_obstetri` ADD CONSTRAINT `pemantauan_meows_obstetri_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pemantauan_meows_obstetri`
  MODIFY COLUMN IF EXISTS `id_observation_pernapasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_saturasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_temperatur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tekanan_darah_sistole` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tekanan_darah_diastole` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_denyut_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ketuban` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_discharge` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_proteinuria` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_code_blue` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pemantauan_pews_anak` DROP FOREIGN KEY IF EXISTS `pemantauan_pews_anak_ibfk_2`;

ALTER TABLE `pemantauan_pews_anak` ADD CONSTRAINT `pemantauan_pews_anak_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pemantauan_pews_anak`
  MODIFY COLUMN IF EXISTS `id_observation_perilaku` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_crt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_respirasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pemantauan_pews_dewasa` DROP FOREIGN KEY IF EXISTS `pemantauan_pews_dewasa_ibfk_1`;

ALTER TABLE `pemantauan_pews_dewasa` ADD CONSTRAINT `pemantauan_pews_dewasa_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pemantauan_pews_dewasa`
  MODIFY COLUMN IF EXISTS `id_observation_laju_respirasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_saturasi_oksigen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suplemen_oksigen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tekanan_darah_sistolik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laju_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_temperatur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pemeriksaan_ginekologi_ralan` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `pemeriksaan_ginekologi_ralan`
  MODIFY COLUMN IF EXISTS `id_observation_inspeksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vagina` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fluxus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fluor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_portio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_uterus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adnexa_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adnexa_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cavum_douglas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pemeriksaan_ginekologi_ranap` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `pemeriksaan_ginekologi_ranap`
  MODIFY COLUMN IF EXISTS `id_observation_inspeksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vagina` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fluxus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fluor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_portio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_uterus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adnexa_kanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adnexa_kiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cavum_douglas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

CREATE TABLE IF NOT EXISTS `pemeriksaan_labpk`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_pemeriksaan` varchar(20) NOT NULL,
  `nama_pemeriksaan` varchar(200) NOT NULL,
  `satuan` varchar(15) NOT NULL,
  `metode` varchar(50) NULL DEFAULT NULL,
  `kategori` varchar(50) NOT NULL,
  `urut` int(10) UNSIGNED NULL DEFAULT NULL,
  `vendor` varchar(15) NOT NULL DEFAULT '',
  `kode_compound` varchar(255) GENERATED ALWAYS AS (concat_ws('-',`kode_pemeriksaan`,`kategori`,`vendor`)) VIRTUAL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `kode_pemeriksaan`(`kode_pemeriksaan`) USING BTREE,
  INDEX `nama_pemeriksaan`(`nama_pemeriksaan`) USING BTREE,
  INDEX `urut`(`urut`) USING BTREE,
  INDEX `vendor`(`vendor`) USING BTREE,
  INDEX `pemeriksaan_labpk_pemeriksaan_labpk_kategori_FK`(`kategori`) USING BTREE,
  INDEX `kode_compund`(`kode_compound`) USING BTREE,
  CONSTRAINT `pemeriksaan_labpk_pemeriksaan_labpk_kategori_FK` FOREIGN KEY (`kategori`) REFERENCES `pemeriksaan_labpk_kategori` (`nama`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `pemeriksaan_labpk_kategori`  (
  `nama` varchar(50) NOT NULL,
  `urut` int(10) UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`nama`) USING BTREE,
  INDEX `urut_idx`(`urut`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `pemeriksaan_obstetri_ralan` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `pemeriksaan_obstetri_ralan`
  MODIFY COLUMN IF EXISTS `id_observation_tfu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_janin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_letak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_panggul` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fluksus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_albus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pembukaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penurunan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tebal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konsistensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_arah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_dalam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_portio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_denominator` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ketuban` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_feto` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pemeriksaan_obstetri_ranap` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `pemeriksaan_obstetri_ranap`
  MODIFY COLUMN IF EXISTS `id_observation_tfu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_janin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_letak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_panggul` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fluksus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_albus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pembukaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penurunan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tebal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konsistensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_arah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vulva` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_portio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_denominator` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ketuban` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_feto` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pemeriksaan_ralan` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `pemeriksaan_ralan` DROP FOREIGN KEY IF EXISTS `pemeriksaan_ralan_ibfk_2`;

ALTER TABLE `pemeriksaan_ralan` ADD CONSTRAINT `pemeriksaan_ralan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pemeriksaan_ralan`
  MODIFY COLUMN IF EXISTS `id_careplan_instruksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pemeriksaan_ranap` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `pemeriksaan_ranap` DROP FOREIGN KEY IF EXISTS `pemeriksaan_ranap_ibfk_2`;

ALTER TABLE `pemeriksaan_ranap` ADD CONSTRAINT `pemeriksaan_ranap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pemeriksaan_ranap`
  MODIFY COLUMN IF EXISTS `id_careplan_instruksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `peminjaman_berkas` DROP FOREIGN KEY IF EXISTS `peminjaman_berkas_ibfk_2`;

ALTER TABLE `peminjaman_berkas` ADD CONSTRAINT `peminjaman_berkas_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penatalaksanaan_terapi_okupasi` DROP FOREIGN KEY IF EXISTS `penatalaksanaan_terapi_okupasi_ibfk_2`;

ALTER TABLE `penatalaksanaan_terapi_okupasi` ADD CONSTRAINT `penatalaksanaan_terapi_okupasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penatalaksanaan_terapi_okupasi`
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anamnesa_general` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tanda_vital` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spesialisasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_okupasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aset_limitasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana_intervensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `pengajuan_cuti` ADD COLUMN IF NOT EXISTS `tmt_kerja` date NOT NULL AFTER `tanggal_akhir`;

ALTER TABLE `pengajuan_cuti` ADD COLUMN IF NOT EXISTS `tat_kerja` date NOT NULL AFTER `tmt_kerja`;

ALTER TABLE `pengajuan_cuti` MODIFY COLUMN IF EXISTS `urgensi` enum('Tahunan','Besar','Sakit','Bersalin','Alasan Penting','Keterangan Lainnya','Lainnya','Panjang (10 Tahun)') NOT NULL AFTER `nik`;

ALTER TABLE `pengajuan_cuti` MODIFY COLUMN IF EXISTS `kepentingan` varchar(150) NOT NULL DEFAULT '' AFTER `jumlah`;

CREATE TABLE IF NOT EXISTS `pengajuan_izin_smc`  (
  `no_pengajuan` varchar(17) NOT NULL,
  `tanggal` date NOT NULL,
  `nik` varchar(20) NOT NULL,
  `tmt` date NOT NULL DEFAULT '0000-00-00',
  `tat` date NOT NULL DEFAULT '0000-00-00',
  `izin` enum('','Tidak Ada','1 Bulan TMT','3 Bulan TMT','6 Bulan TMT','12 Bulan TMT','1 Bulan per Tahun','3 Bulan per Tahun','6 Bulan per Tahun','12 Bulan per Tahun') NOT NULL DEFAULT '',
  `urgensi` enum('Terlambat','Meninggalkan Kerja','Tidak Masuk Kerja','Lainnya') NOT NULL,
  `tanggal_izin` date NOT NULL,
  `jam_mulai` time NOT NULL DEFAULT '00:00:00',
  `jam_akhir` time NOT NULL DEFAULT '00:00:00',
  `kepentingan` varchar(70) NOT NULL,
  `nik_pj` varchar(20) NOT NULL,
  `status` enum('Proses Pengajuan','Disetujui','Ditolak') NOT NULL,
  `normatif` enum('Tidak','Ya') NOT NULL DEFAULT 'Tidak',
  PRIMARY KEY (`no_pengajuan`) USING BTREE,
  INDEX `nik` (`nik`) USING BTREE,
  INDEX `nik_pj` (`nik_pj`) USING BTREE,
  INDEX `nik_3` (`nik`,`tanggal_izin`) USING BTREE,
  INDEX `nik_4` (`nik`,`tmt`,`tat`,`urgensi`) USING BTREE,
  CONSTRAINT `pengajuan_izin_smc_ibfk_1` FOREIGN KEY (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pengajuan_izin_smc_ibfk_2` FOREIGN KEY (`nik_pj`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `pengajuan_izin_smc` ADD COLUMN IF NOT EXISTS `normatif` enum('Tidak','Ya') NOT NULL DEFAULT 'Tidak' AFTER `status`;

UPDATE `pengajuan_izin_smc` SET `urgensi` = 'Meninggalkan Kerja' WHERE `urgensi` = 'Pulang Cepat';

ALTER TABLE `pengajuan_izin_smc` MODIFY COLUMN IF EXISTS `urgensi` enum('Terlambat','Meninggalkan Kerja','Tidak Masuk Kerja','Lainnya') NOT NULL AFTER `izin`;

ALTER TABLE `pengajuan_izin_smc` DROP INDEX IF EXISTS `nik_2`;

ALTER TABLE `pengajuan_izin_smc` ADD INDEX IF NOT EXISTS `nik_4`(`nik`, `tmt`, `tat`, `urgensi`) USING BTREE;

ALTER TABLE `pengeluaran_harian` MODIFY COLUMN IF EXISTS `keterangan` varchar(250) NOT NULL DEFAULT '' AFTER `nip`;

ALTER TABLE `pengkajian_restrain` MODIFY COLUMN IF EXISTS `restrain_farmakologi` text NULL DEFAULT NULL AFTER `restrain_non_farmakologi_keterangan`;

ALTER TABLE `pengkajian_restrain` DROP FOREIGN KEY IF EXISTS `pengkajian_restrain_ibfk_2`;

ALTER TABLE `pengkajian_restrain` ADD CONSTRAINT `pengkajian_restrain_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `pengkajian_restrain`
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_refleks` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pupil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil_observasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pertimbangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_persetujuan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_restrain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_gigi` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `bmi`;

ALTER TABLE `penilaian_awal_keperawatan_gigi` MODIFY COLUMN IF EXISTS `nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat','Tidak ada nyeri','Lain-lain') NOT NULL AFTER `frekuensi`;

ALTER TABLE `penilaian_awal_keperawatan_gigi` MODIFY COLUMN IF EXISTS `rencana` text NOT NULL AFTER `palatum`;

ALTER TABLE `penilaian_awal_keperawatan_gigi` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_gigi_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_gigi` ADD CONSTRAINT `penilaian_awal_keperawatan_gigi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_gigi`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bmi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_perawatan_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebiasaan_sikat_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebiasaan_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_bantu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prothesa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_dengan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekonomi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_budaya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_mulut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_gigi_masalah`
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_igd` MODIFY COLUMN IF EXISTS `provokes` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `nyeri`;

ALTER TABLE `penilaian_awal_keperawatan_igd` MODIFY COLUMN IF EXISTS `quality` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `ket_provokes`;

ALTER TABLE `penilaian_awal_keperawatan_igd` MODIFY COLUMN IF EXISTS `nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `durasi`;

ALTER TABLE `penilaian_awal_keperawatan_igd` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_igd_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_igd` ADD CONSTRAINT `penilaian_awal_keperawatan_igd_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `panggul`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan` MODIFY COLUMN IF EXISTS `provokes` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `nyeri`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan` MODIFY COLUMN IF EXISTS `quality` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `ket_provokes`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan` MODIFY COLUMN IF EXISTS `nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `durasi`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan` MODIFY COLUMN IF EXISTS `masalah` text NOT NULL AFTER `ket_dokter`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `masalah`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_kebidanan_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan` ADD CONSTRAINT `penilaian_awal_keperawatan_kebidanan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lila` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bmi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tfu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bjj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_menstruasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perkawinan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hpht` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usia_kehamilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_imunisasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gpa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ginekologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebiasaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_bantu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prothesa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_dengan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekonomi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_budaya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_letak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_penurunan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_portio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_serviks` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_ketuban` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_panggul` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `keluhan` text NOT NULL AFTER `cara_masuk`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `keluhan`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `psk` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `rp` text NOT NULL AFTER `psk`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `penilaian_nyeri_penyebab` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `penilaian_nyeri`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `penilaian_nyeri_kualitas` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `penilaian_nyeri_ket_penyebab`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `penilaian_nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `penilaian_nyeri_waktu`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `masalah` text NOT NULL AFTER `skrining_gizi_jam_diketahui_dietisen`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY COLUMN IF EXISTS `rencana` text NOT NULL AFTER `masalah`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_kebidanan_ranap_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` ADD CONSTRAINT `penilaian_awal_keperawatan_kebidanan_ranap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip1`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_kebidanan_ranap_ibfk_3`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` ADD CONSTRAINT `penilaian_awal_keperawatan_kebidanan_ranap_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip2`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_kebidanan_ranap_ibfk_4`;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` ADD CONSTRAINT `penilaian_awal_keperawatan_kebidanan_ranap_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cara_masuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_komplikasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_menstruasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perkawinan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gpa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hpht` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usia_kehamilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_imunisasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anc` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ginekologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebiasaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mental` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lila` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tfu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepala_wajah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hidung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_telinga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mulut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_leher` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dada` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_genitalia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekstrimitas_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fungsi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekstrimitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_koordinasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_psiko` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perilaku` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gangguan_jiwa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_dengan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepercayaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendidikan_pj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_letak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_penurunan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_portio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_serviks` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_ketuban` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_panggul` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `bmi`;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `provokes` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `nyeri`;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `quality` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `ket_provokes`;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `durasi`;

ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY COLUMN IF EXISTS `rencana` text NOT NULL AFTER `oftalmoskopikiri`;

ALTER TABLE `penilaian_awal_keperawatan_mata` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_mata_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_mata` ADD CONSTRAINT `penilaian_awal_keperawatan_mata_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `bmi`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY COLUMN IF EXISTS `provokes` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `nyeri`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY COLUMN IF EXISTS `quality` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `ket_provokes`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY COLUMN IF EXISTS `nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `durasi`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY COLUMN IF EXISTS `rencana` text NOT NULL AFTER `ket_dokter`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ralan_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_ralan` ADD CONSTRAINT `penilaian_awal_keperawatan_ralan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ralan`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bmi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_bantu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prothesa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_dengan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekonomi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_budaya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `ld`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi` MODIFY COLUMN IF EXISTS `rencana` text NOT NULL AFTER `ket_dokter`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ralan_bayi_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi` ADD CONSTRAINT `penilaian_awal_keperawatan_ralan_bayi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ld` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_urutan_anak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_kelahiran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tumbuh_kembang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_bantu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prothesa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pengasuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekonomi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_budaya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi_masalah`
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `bmi`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY COLUMN IF EXISTS `provokes` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `nyeri`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY COLUMN IF EXISTS `quality` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `ket_provokes`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY COLUMN IF EXISTS `nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `durasi`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY COLUMN IF EXISTS `rencana` text NOT NULL AFTER `fraily_phenotype_status`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ralan_geriatri_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` ADD CONSTRAINT `penilaian_awal_keperawatan_ralan_geriatri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bmi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_bantu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prothesa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_dengan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekonomi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_budaya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi_kebutuhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_frailty` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_masalah`
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_masalah_geriatri`
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_masalah_psikiatri`
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `informasi`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri` MODIFY COLUMN IF EXISTS `rkd_keluhan` text NOT NULL AFTER `rkd_sakit_sejak`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri` MODIFY COLUMN IF EXISTS `provokes` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `nyeri`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri` MODIFY COLUMN IF EXISTS `quality` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `ket_provokes`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri` MODIFY COLUMN IF EXISTS `nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `ket_dokter`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri` MODIFY COLUMN IF EXISTS `rencana` text NOT NULL AFTER `ket_kk_kebutuhan_edukasi`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ralan_psikiatri_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri` ADD CONSTRAINT `penilaian_awal_keperawatan_ralan_psikiatri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_psikiatri`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rkd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rh_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bunuh_diri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_napza` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kopi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bmi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aktivitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sk_penampilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sk_kognitif` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sk_persepsi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_rencana`
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_rencana_anak`
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_rencana_geriatri`
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_rencana_gigi`
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ralan_rencana_psikiatri`
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `cara_masuk`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `alat_bantu_dipakai` enum('Tidak Ada','Kacamata','Prothesa','Alat Bantu Dengar','Lain-lain') NOT NULL AFTER `riwayat_dirawat_dirs`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `penilaian_nyeri_penyebab` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `penilaian_nyeri`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `penilaian_nyeri_kualitas` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `penilaian_nyeri_ket_penyebab`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `penilaian_nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `penilaian_nyeri_waktu`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY COLUMN IF EXISTS `rencana` text NULL DEFAULT NULL AFTER `skrining_gizi_jam_diketahui_dietisen`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip1`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_ibfk_3`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip2`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_ibfk_4`;

ALTER TABLE `penilaian_awal_keperawatan_ranap` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cara_masuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_bantu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kehamilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alkohol` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_narkoba` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_olahraga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mental` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepala_wajah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_leher` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_saraf_pusat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiovaskuler` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_respirasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mulut_tenggorokan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_abdomen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penglihatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendengaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neurologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_integumen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_muskuloskeletal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_eliminasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pola_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pola_tidur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fungsi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekstrimitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_koordinasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_psiko` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gangguan_jiwa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perilaku` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_dengan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepercayaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendidikan_pj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh_morse` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh_sydney` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `tiba_diruang_rawat`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` MODIFY COLUMN IF EXISTS `perawatan_lanjutan_dirumah` text NOT NULL AFTER `kondisi_klinis_pulang`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` MODIFY COLUMN IF EXISTS `rencana` text NULL DEFAULT NULL AFTER `transportasi_digunakan`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_bayi_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_bayi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip1`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_bayi_ibfk_3`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_bayi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip2`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_bayi_ibfk_4`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_bayi_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cara_masuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tumbuh_kembang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_urutan_anak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_kelahiran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ld` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepala_wajah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_leher` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_saraf_pusat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiovaskuler` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_respirasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mulut_tenggorokan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_abdomen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neurologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penglihatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendengaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_integumen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_muskuloskeletal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_eliminasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_psiko` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perilaku` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gangguan_jiwa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_dengan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pekerjaan_pj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepercayaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendidikan_pj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebutuhan_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_humptydumpty` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perencanaan_pulang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi_masalah`
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi_rencana`
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_masalah`
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` MODIFY COLUMN IF EXISTS `keluhan_utama` text NULL DEFAULT NULL AFTER `hubungan_dengan_pasien`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` MODIFY COLUMN IF EXISTS `perawatan_lanjutan_dirumah` text NOT NULL AFTER `kondisi_klinis_pulang`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` MODIFY COLUMN IF EXISTS `rencana` text NULL DEFAULT NULL AFTER `transportasi_digunakan`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_neonatus_ibfk_2`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_neonatus_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip1`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_neonatus_ibfk_3`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_neonatus_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip2`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` DROP FOREIGN KEY IF EXISTS `penilaian_awal_keperawatan_ranap_neonatus_ibfk_4`;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD CONSTRAINT `penilaian_awal_keperawatan_ranap_neonatus_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus`
  MODIFY COLUMN IF EXISTS `id_observation_cara_masuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prenatal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intranatal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lk_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ld_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lp_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_infeksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_eliminasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_imunisasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_transfusi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebiasaan_ibu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_down_score` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ld` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_golongan_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_saraf_pusat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiovaskuler` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_respirasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gastrointestinal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_neurologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_integumen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_reproduksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_muskuloskeletal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_menikah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pekerjaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepercayaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendidikan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pembayaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_bersama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bahasa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hambatan_belajar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cara_belajar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_gizi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perencanaan_pulang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus_masalah`
  MODIFY COLUMN IF EXISTS `id_condition_masalah` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus_rencana`
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_awal_keperawatan_ranap_rencana`
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_bayi_baru_lahir` MODIFY COLUMN IF EXISTS `pemeriksaan_fisik_lainnya` text NULL DEFAULT NULL AFTER `keterangan_denyut_femoral`;

ALTER TABLE `penilaian_bayi_baru_lahir` MODIFY COLUMN IF EXISTS `pemeriksaan_penunjang` text NULL DEFAULT NULL AFTER `pemeriksaan_fisik_lainnya`;

ALTER TABLE `penilaian_bayi_baru_lahir` MODIFY COLUMN IF EXISTS `diagnosa` text NULL DEFAULT NULL AFTER `pemeriksaan_penunjang`;

ALTER TABLE `penilaian_bayi_baru_lahir` MODIFY COLUMN IF EXISTS `tatalaksana` text NULL DEFAULT NULL AFTER `diagnosa`;

ALTER TABLE `penilaian_bayi_baru_lahir` DROP FOREIGN KEY IF EXISTS `penilaian_bayi_baru_lahir_ibfk_2`;

ALTER TABLE `penilaian_bayi_baru_lahir` ADD CONSTRAINT `penilaian_bayi_baru_lahir_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_bayi_baru_lahir`
  MODIFY COLUMN IF EXISTS `id_observation_penyakit_ibu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obat_kehamilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_antenatal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penyulit_kehamilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_maternal_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kehamilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ketuban` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_persalinan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar_10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pb_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lk_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ld_lahir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan_bayi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tatalaksana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_bishop_scor`
  MODIFY COLUMN IF EXISTS `id_observation_pembukaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendataran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_station` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konsistensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_posisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_dehidrasi` MODIFY COLUMN IF EXISTS `hasil_penilaian` text NULL DEFAULT NULL AFTER `penilaian_totalnilai`;

ALTER TABLE `penilaian_dehidrasi` DROP FOREIGN KEY IF EXISTS `penilaian_dehidrasi_ibfk_2`;

ALTER TABLE `penilaian_dehidrasi` ADD CONSTRAINT `penilaian_dehidrasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_dehidrasi`
  MODIFY COLUMN IF EXISTS `id_observation_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mulut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernafasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_turgor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `informasi`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `pemeriksaan_musculoskeletal` text NOT NULL AFTER `ket_fisik`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `pemeriksaan_neuromuscular` text NOT NULL AFTER `pemeriksaan_musculoskeletal`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `pemeriksaan_cardiopulmonal` text NOT NULL AFTER `pemeriksaan_neuromuscular`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `pemeriksaan_integument` text NOT NULL AFTER `pemeriksaan_cardiopulmonal`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `pengukuran_musculoskeletal` text NOT NULL AFTER `pemeriksaan_integument`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `pengukuran_neuromuscular` text NOT NULL AFTER `pengukuran_musculoskeletal`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `pengukuran_cardiopulmonal` text NOT NULL AFTER `pengukuran_neuromuscular`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `pengukuran_integument` text NOT NULL AFTER `pengukuran_cardiopulmonal`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `penunjang` text NOT NULL AFTER `pengukuran_integument`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `diagnosis_fisio` text NOT NULL AFTER `penunjang`;

ALTER TABLE `penilaian_fisioterapi` MODIFY COLUMN IF EXISTS `rencana_terapi` text NOT NULL AFTER `diagnosis_fisio`;

ALTER TABLE `penilaian_fisioterapi` DROP FOREIGN KEY IF EXISTS `penilaian_fisioterapi_ibfk_2`;

ALTER TABLE `penilaian_fisioterapi` ADD CONSTRAINT `penilaian_fisioterapi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_fisioterapi`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_fisio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alat_bantu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prothesa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_deformitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_adl` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pengukuran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_grace_scor`
  MODIFY COLUMN IF EXISTS `id_observation_usia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_denyut_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sistolik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kreatinin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_killip` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_deviasi_st` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_troponin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_henti_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kategori` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_korban_kekerasan` MODIFY COLUMN IF EXISTS `kekerasan_yang_dialami` text NULL DEFAULT NULL AFTER `hubungan_orang_terdekat`;

ALTER TABLE `penilaian_korban_kekerasan` MODIFY COLUMN IF EXISTS `dampak_kekerasan` text NULL DEFAULT NULL AFTER `yang_melakukan_kekerasan`;

ALTER TABLE `penilaian_korban_kekerasan` MODIFY COLUMN IF EXISTS `tanda_tanda_didapatkan` text NULL DEFAULT NULL AFTER `dampak_kekerasan`;

ALTER TABLE `penilaian_korban_kekerasan` DROP FOREIGN KEY IF EXISTS `penilaian_korban_kekerasan_ibfk_2`;

ALTER TABLE `penilaian_korban_kekerasan` ADD CONSTRAINT `penilaian_korban_kekerasan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_korban_kekerasan`
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_saudara` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hub_terdekat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kekerasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tempat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sering` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemicu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pelaku` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dampak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tanda` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pendampingan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_kelainan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepala` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_thoraks` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_leher` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_abdomen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_genitalia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekstrimitas_atas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekstrimitas_bawah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_anak` MODIFY COLUMN IF EXISTS `hasil_skrining` text NULL DEFAULT NULL AFTER `penilaian_humptydumpty_totalnilai`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_anak` MODIFY COLUMN IF EXISTS `saran` text NULL DEFAULT NULL AFTER `hasil_skrining`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_anak` DROP FOREIGN KEY IF EXISTS `penilaian_lanjutan_resiko_jatuh_anak_ibfk_2`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_anak` ADD CONSTRAINT `penilaian_lanjutan_resiko_jatuh_anak_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_anak`
  MODIFY COLUMN IF EXISTS `id_observation_humpty1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_humpty2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_humpty3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_humpty4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_humpty5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_humpty6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_humpty7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil_skrining` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_saran` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_dewasa` MODIFY COLUMN IF EXISTS `hasil_skrining` text NULL DEFAULT NULL AFTER `penilaian_jatuhmorse_totalnilai`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_dewasa` MODIFY COLUMN IF EXISTS `saran` text NULL DEFAULT NULL AFTER `hasil_skrining`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_dewasa` DROP FOREIGN KEY IF EXISTS `penilaian_lanjutan_resiko_jatuh_dewasa_ibfk_2`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_dewasa` ADD CONSTRAINT `penilaian_lanjutan_resiko_jatuh_dewasa_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_dewasa`
  MODIFY COLUMN IF EXISTS `id_observation_morse1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil_skrining` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_saran` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_geriatri` MODIFY COLUMN IF EXISTS `hasil_skrining` text NULL DEFAULT NULL AFTER `penilaian_jatuh_totalnilai`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_geriatri` MODIFY COLUMN IF EXISTS `saran` text NULL DEFAULT NULL AFTER `hasil_skrining`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_geriatri` DROP FOREIGN KEY IF EXISTS `penilaian_lanjutan_resiko_jatuh_geriatri_ibfk_1`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_geriatri` ADD CONSTRAINT `penilaian_lanjutan_resiko_jatuh_geriatri_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_geriatri`
  MODIFY COLUMN IF EXISTS `id_observation_jatuh1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jatuh11` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil_skrining` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_saran` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_lansia` MODIFY COLUMN IF EXISTS `hasil_skrining` text NULL DEFAULT NULL AFTER `penilaian_jatuhmorse_totalnilai`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_lansia` MODIFY COLUMN IF EXISTS `saran` text NULL DEFAULT NULL AFTER `hasil_skrining`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_lansia` DROP FOREIGN KEY IF EXISTS `penilaian_lanjutan_resiko_jatuh_lansia_ibfk_1`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_lansia` ADD CONSTRAINT `penilaian_lanjutan_resiko_jatuh_lansia_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_lansia`
  MODIFY COLUMN IF EXISTS `id_observation_morse1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_morse6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil_skrining` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_saran` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_psikiatri` MODIFY COLUMN IF EXISTS `hasil_skrining` text NULL DEFAULT NULL AFTER `penilaian_jatuhedmonson_totalnilai`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_psikiatri` MODIFY COLUMN IF EXISTS `saran` text NULL DEFAULT NULL AFTER `hasil_skrining`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_psikiatri` DROP FOREIGN KEY IF EXISTS `penilaian_lanjutan_resiko_jatuh_psikiatri_ibfk_2`;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_psikiatri` ADD CONSTRAINT `penilaian_lanjutan_resiko_jatuh_psikiatri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_lanjutan_resiko_jatuh_psikiatri`
  MODIFY COLUMN IF EXISTS `id_observation_edmonson1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edmonson2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edmonson3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edmonson4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edmonson5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edmonson6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil_skrining` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_saran` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_lanjutan_skrining_fungsional` DROP FOREIGN KEY IF EXISTS `penilaian_lanjutan_skrining_fungsional_ibfk_2`;

ALTER TABLE `penilaian_lanjutan_skrining_fungsional` ADD CONSTRAINT `penilaian_lanjutan_skrining_fungsional_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_lanjutan_skrining_fungsional`
  MODIFY COLUMN IF EXISTS `id_observation_barthel1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_barthel10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_level_kecemasan_ranap_anak` DROP FOREIGN KEY IF EXISTS `penilaian_level_kecemasan_ranap_anak_ibfk_2`;

ALTER TABLE `penilaian_level_kecemasan_ranap_anak` ADD CONSTRAINT `penilaian_level_kecemasan_ranap_anak_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_level_kecemasan_ranap_anak`
  MODIFY COLUMN IF EXISTS `id_observation_ansietas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ketegangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ketakutan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tidur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecerdasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_depresi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_somatik_otot` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_somatik_sensorik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardiovaskular` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_respiratori` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pencernaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_urogenital` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_otonom` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_wawancara` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_mcu` MODIFY COLUMN IF EXISTS `proc_mastoideus` enum('Tidak Ada','Ada','Normal','Tidak Normal','-') NOT NULL AFTER `selaput_pendengaran`;

ALTER TABLE `penilaian_mcu` MODIFY COLUMN IF EXISTS `bunyi_tambahan` enum('Tidak Ada','Wheezing','Tronkhi','Ronchi','-') NOT NULL AFTER `bunyi_napas`;

ALTER TABLE `penilaian_mcu` MODIFY COLUMN IF EXISTS `bunyi_jantung` enum('Reguler','Irreguler','Korotkoff I, II','Gallop','Lain-lain','-') NOT NULL AFTER `ictus_cordis`;

ALTER TABLE `penilaian_mcu` MODIFY COLUMN IF EXISTS `auskultasi` enum('Normal','Meningkat (>4x/menit)','Bising Usus Meningkat','Bising Usus Menurun','-') NOT NULL AFTER `perkusi_abdomen`;

ALTER TABLE `penilaian_mcu` MODIFY COLUMN IF EXISTS `costovertebral` enum('Tidak Ada','Ada','Ada Di Kiri','Ada Di Kanan','-') NOT NULL AFTER `limpa`;

ALTER TABLE `penilaian_mcu` DROP FOREIGN KEY IF EXISTS `penilaian_mcu_ibfk_2`;

ALTER TABLE `penilaian_mcu` ADD CONSTRAINT `penilaian_mcu_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_mcu`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bmi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klasifikasi_bmi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lingkar_pinggang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_pinggang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_telinga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hidung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mulut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_leher` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_paru` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mamae` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_abdomen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_punggung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kulit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekstrimitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_genitalia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rad` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spirometri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gaya_hidup` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_anjuran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_hemodialisa` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `anti_hcv`;

ALTER TABLE `penilaian_medis_hemodialisa` DROP FOREIGN KEY IF EXISTS `penilaian_medis_hemodialisa_ibfk_2`;

ALTER TABLE `penilaian_medis_hemodialisa` ADD CONSTRAINT `penilaian_medis_hemodialisa_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_hemodialisa`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_ginjal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_dialisis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_serologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_igd` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_igd` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_igd` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_igd` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_igd` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_medis_igd` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_igd` DROP FOREIGN KEY IF EXISTS `penilaian_medis_igd_ibfk_2`;

ALTER TABLE `penilaian_medis_igd` ADD CONSTRAINT `penilaian_medis_igd_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_igd`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rad` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_medis_ralan` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjang`;

ALTER TABLE `penilaian_medis_ralan` MODIFY COLUMN IF EXISTS `konsulrujuk` text NOT NULL AFTER `tata`;

ALTER TABLE `penilaian_medis_ralan` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan` ADD CONSTRAINT `penilaian_medis_ralan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konsul_rujuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_anak` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_anak` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_anak` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_anak` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_anak` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_medis_ralan_anak` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjang`;

ALTER TABLE `penilaian_medis_ralan_anak` MODIFY COLUMN IF EXISTS `konsul` text NOT NULL AFTER `tata`;

ALTER TABLE `penilaian_medis_ralan_anak` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_anak_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_anak` ADD CONSTRAINT `penilaian_medis_ralan_anak_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_anak`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konsul` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `lainnya` text NOT NULL AFTER `muskulos`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `lab` text NOT NULL AFTER `ket_lokalis`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `rad` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `pemeriksaan` text NOT NULL AFTER `rad`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `pemeriksaan`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `diagnosis2` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `permasalahan` text NOT NULL AFTER `diagnosis2`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `terapi` text NOT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `terapi`;

ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_bedah` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_bedah_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_bedah` ADD CONSTRAINT `penilaian_medis_ralan_bedah_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_bedah`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `wajah` text NOT NULL AFTER `keterangan_ekstremitas`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `intra` text NOT NULL AFTER `wajah`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `gigigeligi` text NOT NULL AFTER `intra`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `lab` text NOT NULL AFTER `gigigeligi`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `rad` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `penunjang` text NOT NULL AFTER `rad`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjang`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `diagnosis2` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `permasalahan` text NOT NULL AFTER `diagnosis2`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `terapi` text NOT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `terapi`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_bedah_mulut_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut` ADD CONSTRAINT `penilaian_medis_ralan_bedah_mulut_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_bedah_mulut`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_wajah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gigigeligi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `keluhan_utama` text NULL DEFAULT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `gejala_menyertai` text NULL DEFAULT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `faktor_pencetus` text NULL DEFAULT NULL AFTER `gejala_menyertai`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `keterangan_riwayat_penyakit_dahulu` text NULL DEFAULT NULL AFTER `riwayat_penyakit_dahulu`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `riwayat_kehamilan` text NULL DEFAULT NULL AFTER `keterangan_riwayat_penyakit_dahulu`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `riwayat_obat_diminum` text NULL DEFAULT NULL AFTER `keterangan_riwayat_pekerjaan`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `status_lokalisata` text NULL DEFAULT NULL AFTER `keterangan_status_kelainan_anggota_gerak`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `laborat` text NULL DEFAULT NULL AFTER `psikiatrik_insight`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `radiologi` text NULL DEFAULT NULL AFTER `laborat`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `ekg` text NULL DEFAULT NULL AFTER `radiologi`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `diagnosis` text NULL DEFAULT NULL AFTER `ekg`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `permasalahan` text NULL DEFAULT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `instruksi_medis` text NULL DEFAULT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `rencana_target` text NULL DEFAULT NULL AFTER `instruksi_medis`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY COLUMN IF EXISTS `edukasi` text NULL DEFAULT NULL AFTER `fisik_pulang_rr`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_gawat_darurat_psikiatri_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` ADD CONSTRAINT `penilaian_medis_ralan_gawat_darurat_psikiatri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gejala` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_kehamilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sosial` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_faktor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_kelainan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikiatrik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rad` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_instruksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana_target` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pulang_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_pulang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `kondisi_umum` text NOT NULL AFTER `rr`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `kondisi_sosial` text NOT NULL AFTER `status_psikologis_gds`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `lainnya` text NOT NULL AFTER `status_nutrisi`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `lab` text NOT NULL AFTER `lainnya`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `rad` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `pemeriksaan` text NOT NULL AFTER `rad`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `pemeriksaan`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `diagnosis2` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `permasalahan` text NOT NULL AFTER `diagnosis2`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `terapi` text NOT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `terapi`;

ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_geriatri` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_geriatri_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_geriatri` ADD CONSTRAINT `penilaian_medis_ralan_geriatri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_geriatri`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tulang_belakang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_integument` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gds` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_sosial` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mmse` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fungsional` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_jantung` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_jantung_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_jantung` ADD CONSTRAINT `penilaian_medis_ralan_jantung_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_jantung`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_kandungan` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_kandungan` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_kandungan` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_kandungan` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_kandungan` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_medis_ralan_kandungan` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ralan_kandungan` MODIFY COLUMN IF EXISTS `konsul` text NOT NULL AFTER `tata`;

ALTER TABLE `penilaian_medis_ralan_kandungan` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_kandungan_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_kandungan` ADD CONSTRAINT `penilaian_medis_ralan_kandungan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_kandungan`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tfu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_obstetri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ultra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konsul` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_inspekulo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rt` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpo`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `statusderma` text NOT NULL AFTER `gcs`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `pemeriksaan` text NOT NULL AFTER `statusderma`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `pemeriksaan`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `diagnosis2` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `permasalahan` text NOT NULL AFTER `diagnosis2`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `terapi` text NOT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `terapi`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_kulitdankelamin_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` ADD CONSTRAINT `penilaian_medis_ralan_kulitdankelamin_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_kulitdankelamin`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statusderma` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_mata` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_mata` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_mata` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_mata` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_mata` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `pemeriksaan`;

ALTER TABLE `penilaian_medis_ralan_mata` MODIFY COLUMN IF EXISTS `diagnosisbdg` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_mata` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_mata` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_mata_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_mata` ADD CONSTRAINT `penilaian_medis_ralan_mata_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_mata`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_visus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cc` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_con` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cornea` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_coa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pupil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lensa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fundus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_papil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_retina` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_makula` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mbo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tes` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosisbdg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `lainnya` text NOT NULL AFTER `keterangan_muskulos`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `lab` text NOT NULL AFTER `lainnya`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `rad` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `penunjanglain` text NOT NULL AFTER `rad`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjanglain`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `diagnosis2` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `permasalahan` text NOT NULL AFTER `diagnosis2`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `terapi` text NOT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `terapi`;

ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_neurologi` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_neurologi_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_neurologi` ADD CONSTRAINT `penilaian_medis_ralan_neurologi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_neurologi`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `lainnya` text NOT NULL AFTER `muskulos`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `lab` text NOT NULL AFTER `ket_lokalis`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `rad` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `pemeriksaan` text NOT NULL AFTER `rad`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `pemeriksaan`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `diagnosis2` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `permasalahan` text NOT NULL AFTER `diagnosis2`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `terapi` text NOT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `terapi`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_orthopedi_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_orthopedi` ADD CONSTRAINT `penilaian_medis_ralan_orthopedi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_orthopedi`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `lainnya` text NOT NULL AFTER `muskulos`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `lab` text NOT NULL AFTER `ket_lokalis`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `rad` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `pemeriksaan` text NOT NULL AFTER `rad`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `pemeriksaan`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `diagnosis2` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `permasalahan` text NOT NULL AFTER `diagnosis2`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `terapi` text NOT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `terapi`;

ALTER TABLE `penilaian_medis_ralan_paru` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_paru` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_paru_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_paru` ADD CONSTRAINT `penilaian_medis_ralan_paru_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_paru`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `kondisi` text NOT NULL AFTER `alergi`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `lainnya` text NOT NULL AFTER `keterangan_ekstremitas`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `lab` text NOT NULL AFTER `lainnya`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `rad` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `penunjanglain` text NOT NULL AFTER `rad`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjanglain`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `diagnosis2` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `permasalahan` text NOT NULL AFTER `diagnosis2`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `terapi` text NOT NULL AFTER `permasalahan`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `tindakan` text NOT NULL AFTER `terapi`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tindakan`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_penyakit_dalam_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` ADD CONSTRAINT `penilaian_medis_ralan_penyakit_dalam_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_penyakit_dalam`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `penampilan` text NOT NULL AFTER `alergi`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `pembicaraan` text NOT NULL AFTER `penampilan`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `psikomotor` text NOT NULL AFTER `pembicaraan`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `sikap` text NOT NULL AFTER `psikomotor`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `mood` text NOT NULL AFTER `sikap`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `fungsi_kognitif` text NOT NULL AFTER `mood`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `gangguan_persepsi` text NOT NULL AFTER `fungsi_kognitif`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `proses_pikir` text NOT NULL AFTER `gangguan_persepsi`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `pengendalian_impuls` text NOT NULL AFTER `proses_pikir`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `tilikan` text NOT NULL AFTER `pengendalian_impuls`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `rta` text NOT NULL AFTER `tilikan`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `ket_fisik` text NOT NULL AFTER `kulit`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `penunjang` text NOT NULL AFTER `ket_fisik`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjang`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `tata` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY COLUMN IF EXISTS `konsulrujuk` text NOT NULL AFTER `tata`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_psikiatrik_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_psikiatrik` ADD CONSTRAINT `penilaian_medis_ralan_psikiatrik_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_psikiatrik`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikiatrik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konsul_rujuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY COLUMN IF EXISTS `keluhan_utama` text NULL DEFAULT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY COLUMN IF EXISTS `rps` text NULL DEFAULT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY COLUMN IF EXISTS `rpd` text NULL DEFAULT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY COLUMN IF EXISTS `lainnya` text NULL DEFAULT NULL AFTER `keterangan_muskulos`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY COLUMN IF EXISTS `diagnosa_medis` text NULL DEFAULT NULL AFTER `kebutuhan_fungsional`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY COLUMN IF EXISTS `diagnosa_fungsi` text NULL DEFAULT NULL AFTER `diagnosa_medis`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY COLUMN IF EXISTS `penunjang_lain` text NULL DEFAULT NULL AFTER `diagnosa_fungsi`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY COLUMN IF EXISTS `edukasi` text NULL DEFAULT NULL AFTER `terapi_lainnya`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_rehab_medik_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_rehab_medik` ADD CONSTRAINT `penilaian_medis_ralan_rehab_medik_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_rehab_medik`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_jatuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_resiko_nutrisional` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebutuhan_fungsional` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_medis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_fungsi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_tht` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ralan_tht` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ralan_tht` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ralan_tht` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjang`;

ALTER TABLE `penilaian_medis_ralan_tht` MODIFY COLUMN IF EXISTS `diagnosisbanding` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ralan_tht` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tatalaksana`;

ALTER TABLE `penilaian_medis_ralan_tht` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_tht_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_tht` ADD CONSTRAINT `penilaian_medis_ralan_tht_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_tht`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rad` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tes_pendengaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis_banding` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tatalaksana` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ralan_urologi` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ralan_urologi_ibfk_2`;

ALTER TABLE `penilaian_medis_ralan_urologi` ADD CONSTRAINT `penilaian_medis_ralan_urologi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ralan_urologi`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_kebiasaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_operasi_urologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_urologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_radiologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ranap` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ranap` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ranap` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ranap` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ranap` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_medis_ranap` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjang`;

ALTER TABLE `penilaian_medis_ranap` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tata`;

ALTER TABLE `penilaian_medis_ranap` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ranap_ibfk_2`;

ALTER TABLE `penilaian_medis_ranap` ADD CONSTRAINT `penilaian_medis_ranap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ranap`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lokalis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rad` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ranap_jantung` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ranap_jantung_ibfk_2`;

ALTER TABLE `penilaian_medis_ranap_jantung` ADD CONSTRAINT `penilaian_medis_ranap_jantung_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ranap_jantung`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_nutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ranap_kandungan` MODIFY COLUMN IF EXISTS `keluhan_utama` text NOT NULL AFTER `hubungan`;

ALTER TABLE `penilaian_medis_ranap_kandungan` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_medis_ranap_kandungan` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_medis_ranap_kandungan` MODIFY COLUMN IF EXISTS `rpk` text NOT NULL AFTER `rpd`;

ALTER TABLE `penilaian_medis_ranap_kandungan` MODIFY COLUMN IF EXISTS `rpo` text NOT NULL AFTER `rpk`;

ALTER TABLE `penilaian_medis_ranap_kandungan` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ranap_kandungan` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tata`;

ALTER TABLE `penilaian_medis_ranap_kandungan` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ranap_kandungan_ibfk_2`;

ALTER TABLE `penilaian_medis_ranap_kandungan` ADD CONSTRAINT `penilaian_medis_ranap_kandungan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ranap_kandungan`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tfu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obstetri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_djj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_obstetri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ultra` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kardio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_his` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_inspekulo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rt` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ranap_neonatus` MODIFY COLUMN IF EXISTS `pemeriksaan_regional` text NOT NULL AFTER `kelainan_lainnya`;

ALTER TABLE `penilaian_medis_ranap_neonatus` MODIFY COLUMN IF EXISTS `lab` text NOT NULL AFTER `pemeriksaan_regional`;

ALTER TABLE `penilaian_medis_ranap_neonatus` MODIFY COLUMN IF EXISTS `radiologi` text NOT NULL AFTER `lab`;

ALTER TABLE `penilaian_medis_ranap_neonatus` MODIFY COLUMN IF EXISTS `penunjanglainnya` text NOT NULL AFTER `radiologi`;

ALTER TABLE `penilaian_medis_ranap_neonatus` MODIFY COLUMN IF EXISTS `diagnosis` text NOT NULL AFTER `penunjanglainnya`;

ALTER TABLE `penilaian_medis_ranap_neonatus` MODIFY COLUMN IF EXISTS `tata` text NOT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_medis_ranap_neonatus` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `tata`;

ALTER TABLE `penilaian_medis_ranap_neonatus` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ranap_neonatus_ibfk_2`;

ALTER TABLE `penilaian_medis_ranap_neonatus` ADD CONSTRAINT `penilaian_medis_ranap_neonatus_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ranap_neonatus`
  MODIFY COLUMN IF EXISTS `id_observation_obstetri_ibu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skrining_ibu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_obstetri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_faktor_risiko` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_persalinan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penilaian_awal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar_5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_apgar_10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_down_score` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ld` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kelainan_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_regional` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_radiologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_medis_ranap_psikiatrik` DROP FOREIGN KEY IF EXISTS `penilaian_medis_ranap_psikiatrik_ibfk_2`;

ALTER TABLE `penilaian_medis_ranap_psikiatrik` ADD CONSTRAINT `penilaian_medis_ranap_psikiatrik_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_medis_ranap_psikiatrik`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikiatrik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gcs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ket_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_konsul_rujuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_pasien_imunitas_rendah` MODIFY COLUMN IF EXISTS `riwayat_penyakit_keluhan` text NULL DEFAULT NULL AFTER `kebutuhan_ruang_perawatan`;

ALTER TABLE `penilaian_pasien_imunitas_rendah` MODIFY COLUMN IF EXISTS `riwayat_penyakit_keluarga` text NULL DEFAULT NULL AFTER `riwayat_penyakit_keluhan`;

ALTER TABLE `penilaian_pasien_imunitas_rendah` MODIFY COLUMN IF EXISTS `riwayat_pengobatan` text NULL DEFAULT NULL AFTER `riwayat_vaksinasi`;

ALTER TABLE `penilaian_pasien_imunitas_rendah` MODIFY COLUMN IF EXISTS `diagnosa_utama` text NULL DEFAULT NULL AFTER `riwayat_pengobatan`;

ALTER TABLE `penilaian_pasien_imunitas_rendah` MODIFY COLUMN IF EXISTS `diagnosa_tambahan` text NULL DEFAULT NULL AFTER `diagnosa_utama`;

ALTER TABLE `penilaian_pasien_imunitas_rendah` DROP FOREIGN KEY IF EXISTS `penilaian_pasien_imunitas_rendah_ibfk_2`;

ALTER TABLE `penilaian_pasien_imunitas_rendah` ADD CONSTRAINT `penilaian_pasien_imunitas_rendah_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_pasien_imunitas_rendah`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_tambahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mengetahui` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ruang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vaksinasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pengobatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_pasien_keracunan` MODIFY COLUMN IF EXISTS `keluhan` text NULL DEFAULT NULL AFTER `keterangan_tempat_kejadian`;

ALTER TABLE `penilaian_pasien_keracunan` MODIFY COLUMN IF EXISTS `riwayat_penyakit_sekarang` text NULL DEFAULT NULL AFTER `keluhan`;

ALTER TABLE `penilaian_pasien_keracunan` MODIFY COLUMN IF EXISTS `pengobatan_sebelum_igd` text NULL DEFAULT NULL AFTER `urine`;

ALTER TABLE `penilaian_pasien_keracunan` MODIFY COLUMN IF EXISTS `diagnosis` text NULL DEFAULT NULL AFTER `pengobatan_sebelum_igd`;

ALTER TABLE `penilaian_pasien_keracunan` MODIFY COLUMN IF EXISTS `pemeriksaan_penunjang` text NULL DEFAULT NULL AFTER `diagnosis`;

ALTER TABLE `penilaian_pasien_keracunan` MODIFY COLUMN IF EXISTS `penatalaksanaan_diberikan` text NULL DEFAULT NULL AFTER `pemeriksaan_penunjang`;

ALTER TABLE `penilaian_pasien_keracunan` DROP FOREIGN KEY IF EXISTS `penilaian_pasien_keracunan_ibfk_2`;

ALTER TABLE `penilaian_pasien_keracunan` ADD CONSTRAINT `penilaian_pasien_keracunan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_pasien_keracunan`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tempat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hamil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_menyusui` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penyebab` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemaparan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kejadian` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bau` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pupil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_urine` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pengobatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_pasien_penyakit_menular` MODIFY COLUMN IF EXISTS `keluhan_yang_dirasakan_saat_ini` text NULL DEFAULT NULL AFTER `kebutuhan_ruang_rawat`;

ALTER TABLE `penilaian_pasien_penyakit_menular` MODIFY COLUMN IF EXISTS `riwayat_penyakit_keluarga` text NULL DEFAULT NULL AFTER `keluhan_yang_dirasakan_saat_ini`;

ALTER TABLE `penilaian_pasien_penyakit_menular` MODIFY COLUMN IF EXISTS `riwayat_pengobatan` text NULL DEFAULT NULL AFTER `riwayat_vaksinasi`;

ALTER TABLE `penilaian_pasien_penyakit_menular` MODIFY COLUMN IF EXISTS `diagnosa_utama` text NULL DEFAULT NULL AFTER `riwayat_pengobatan`;

ALTER TABLE `penilaian_pasien_penyakit_menular` MODIFY COLUMN IF EXISTS `diagnosa_tambahan` text NULL DEFAULT NULL AFTER `diagnosa_utama`;

ALTER TABLE `penilaian_pasien_penyakit_menular` DROP FOREIGN KEY IF EXISTS `penilaian_pasien_penyakit_menular_ibfk_2`;

ALTER TABLE `penilaian_pasien_penyakit_menular` ADD CONSTRAINT `penilaian_pasien_penyakit_menular_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_pasien_penyakit_menular`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_tambahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_informasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mengetahui` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_serumah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_transmisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ruang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_vaksinasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pengobatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_pasien_terminal` MODIFY COLUMN IF EXISTS `diagnosa` text NOT NULL AFTER `tanggal`;

ALTER TABLE `penilaian_pasien_terminal` MODIFY COLUMN IF EXISTS `rps` text NOT NULL AFTER `diagnosa`;

ALTER TABLE `penilaian_pasien_terminal` MODIFY COLUMN IF EXISTS `rpd` text NOT NULL AFTER `rps`;

ALTER TABLE `penilaian_pasien_terminal` MODIFY COLUMN IF EXISTS `kebutuhan_spiritual_pasien` text NULL DEFAULT NULL AFTER `tanda_klinis_menjelang_kematian`;

ALTER TABLE `penilaian_pasien_terminal` DROP FOREIGN KEY IF EXISTS `penilaian_pasien_terminal_ibfk_2`;

ALTER TABLE `penilaian_pasien_terminal` ADD CONSTRAINT `penilaian_pasien_terminal_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_pasien_terminal`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rps` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rpd` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan_umum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tahap_ajal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tanda_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spiritual` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_pre_anestesi` DROP FOREIGN KEY IF EXISTS `penilaian_pre_anestesi_ibfk_2`;

ALTER TABLE `penilaian_pre_anestesi` ADD CONSTRAINT `penilaian_pre_anestesi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_pre_anestesi`
  MODIFY COLUMN IF EXISTS `id_observation_tanggal_operasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rencana_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_io2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernapasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_cardio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_paru` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_abdomen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_extrimitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_endokrin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_ginjal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_obatobatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_laborat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi_obat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alkohol` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebiasaan_obat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_medis_cardio` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_medis_respiratory` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_medis_endocrine` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_medis_lainnya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_asa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_puasa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_catatan_khusus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_pre_induksi` MODIFY COLUMN IF EXISTS `perencanaan` text NULL DEFAULT NULL AFTER `asesmen`;

ALTER TABLE `penilaian_pre_induksi` MODIFY COLUMN IF EXISTS `infus_perifier` text NULL DEFAULT NULL AFTER `perencanaan`;

ALTER TABLE `penilaian_pre_induksi` MODIFY COLUMN IF EXISTS `intubasi_keterangan` text NULL DEFAULT NULL AFTER `intubasi_tracheostomi`;

ALTER TABLE `penilaian_pre_induksi` MODIFY COLUMN IF EXISTS `teknik_regional_obat_obatan` text NULL DEFAULT NULL AFTER `teknik_regional_kateter_viksasi`;

ALTER TABLE `penilaian_pre_induksi` MODIFY COLUMN IF EXISTS `teknik_regional_komplikasi` text NULL DEFAULT NULL AFTER `teknik_regional_obat_obatan`;

ALTER TABLE `penilaian_pre_induksi` DROP FOREIGN KEY IF EXISTS `penilaian_pre_induksi_ibfk_2`;

ALTER TABLE `penilaian_pre_induksi` ADD CONSTRAINT `penilaian_pre_induksi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_pre_induksi`
  MODIFY COLUMN IF EXISTS `id_observation_tensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ekg` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lain_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_asesmen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_infus_perifier` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cvc` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_posisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_premedikasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_induksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_face_mask` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nasopharing` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ett` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lma` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tracheostomi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bronchoscopi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_glidescopi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tatalaksana_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intubasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sulit_ventilasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sulit_intubasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ventilasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_regional` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kateter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_komplikasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_perencanaan` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_pre_operasi` MODIFY COLUMN IF EXISTS `ringkasan_klinik` text NULL DEFAULT NULL AFTER `kd_dokter`;

ALTER TABLE `penilaian_pre_operasi` MODIFY COLUMN IF EXISTS `pemeriksaan_fisik` text NULL DEFAULT NULL AFTER `ringkasan_klinik`;

ALTER TABLE `penilaian_pre_operasi` MODIFY COLUMN IF EXISTS `pemeriksaan_diagnostik` text NULL DEFAULT NULL AFTER `pemeriksaan_fisik`;

ALTER TABLE `penilaian_pre_operasi` MODIFY COLUMN IF EXISTS `diagnosa_pre_operasi` text NULL DEFAULT NULL AFTER `pemeriksaan_diagnostik`;

ALTER TABLE `penilaian_pre_operasi` MODIFY COLUMN IF EXISTS `rencana_tindakan_bedah` text NULL DEFAULT NULL AFTER `diagnosa_pre_operasi`;

ALTER TABLE `penilaian_pre_operasi` MODIFY COLUMN IF EXISTS `hal_hal_yang_perludi_persiapkan` text NULL DEFAULT NULL AFTER `rencana_tindakan_bedah`;

ALTER TABLE `penilaian_pre_operasi` MODIFY COLUMN IF EXISTS `terapi_pre_operasi` text NULL DEFAULT NULL AFTER `hal_hal_yang_perludi_persiapkan`;

ALTER TABLE `penilaian_pre_operasi` DROP FOREIGN KEY IF EXISTS `penilaian_pre_operasi_ibfk_2`;

ALTER TABLE `penilaian_pre_operasi` ADD CONSTRAINT `penilaian_pre_operasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_pre_operasi`
  MODIFY COLUMN IF EXISTS `id_observation_ringkasan_klinik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemeriksaan_diagnostik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_psikologi` MODIFY COLUMN IF EXISTS `ciri_menyolok` text NOT NULL AFTER `penggunaan_kata`;

ALTER TABLE `penilaian_psikologi` DROP FOREIGN KEY IF EXISTS `penilaian_psikologi_ibfk_2`;

ALTER TABLE `penilaian_psikologi` ADD CONSTRAINT `penilaian_psikologi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_psikologi`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_observasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ciri_menyolok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil_psikotes` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kepribadian` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikodinamika` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `ket_anamnesis` text NULL DEFAULT NULL AFTER `tujuan_pemeriksaan`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `keluhan_utama` text NULL DEFAULT NULL AFTER `ket_anamnesis`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `riwayat_penyakit` text NULL DEFAULT NULL AFTER `keluhan_utama`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `riwayat_keluhan` text NULL DEFAULT NULL AFTER `riwayat_penyakit`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `riwayat_hidup_singkat` text NULL DEFAULT NULL AFTER `permasalahan_ekspektasi`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `dinamika_psikologis` text NULL DEFAULT NULL AFTER `psikotes_hasil`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `diagnosa_psikologis` text NULL DEFAULT NULL AFTER `dinamika_psikologis`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `manifestasi_fungsi_psikologis` text NULL DEFAULT NULL AFTER `diagnosa_psikologis`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `rencana_intervensi` text NULL DEFAULT NULL AFTER `manifestasi_fungsi_psikologis`;

ALTER TABLE `penilaian_psikologi_klinis` MODIFY COLUMN IF EXISTS `evaluasi` text NULL DEFAULT NULL AFTER `target_terapi7`;

ALTER TABLE `penilaian_psikologi_klinis` DROP FOREIGN KEY IF EXISTS `penilaian_psikologi_klinis_ibfk_2`;

ALTER TABLE `penilaian_psikologi_klinis` ADD CONSTRAINT `penilaian_psikologi_klinis_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_psikologi_klinis`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_penyakit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_keluhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_permasalahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_hidup` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_psikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_patologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_psikotes` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamika` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_manifestasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana_intervensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pelaksanaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_risiko_dekubitus` DROP FOREIGN KEY IF EXISTS `penilaian_risiko_dekubitus_ibfk_2`;

ALTER TABLE `penilaian_risiko_dekubitus` ADD CONSTRAINT `penilaian_risiko_dekubitus_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_risiko_dekubitus`
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_mental` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aktifitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mobilitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_inkontinensia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kategori` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_risiko_jatuh_neonatus` DROP FOREIGN KEY IF EXISTS `penilaian_risiko_jatuh_neonatus_ibfk_2`;

ALTER TABLE `penilaian_risiko_jatuh_neonatus` ADD CONSTRAINT `penilaian_risiko_jatuh_neonatus_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_risiko_jatuh_neonatus`
  MODIFY COLUMN IF EXISTS `id_observation_intervensi1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intervensi2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intervensi3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intervensi4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intervensi5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intervensi6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intervensi7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intervensi8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_intervensi9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sasaran1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sasaran2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sasaran3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sasaran4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_evaluasi3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_tambahan_beresiko_melarikan_diri` MODIFY COLUMN IF EXISTS `faktor_faktor_pencegahan` text NULL DEFAULT NULL AFTER `dinamis_skortotal`;

ALTER TABLE `penilaian_tambahan_beresiko_melarikan_diri` DROP FOREIGN KEY IF EXISTS `penilaian_tambahan_beresiko_melarikan_diri_ibfk_2`;

ALTER TABLE `penilaian_tambahan_beresiko_melarikan_diri` ADD CONSTRAINT `penilaian_tambahan_beresiko_melarikan_diri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_tambahan_beresiko_melarikan_diri`
  MODIFY COLUMN IF EXISTS `id_observation_statik_riwayat_melarikan_diri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_riwayat_penolakan_pengobatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_usia_dibawah_35` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_laki_laki` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_diagnosis_skizofrenia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_belum_menikah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_riwayat_penggunaan_napza` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_diagnosis_gangguan_kepribadian` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_riwayat_kriminal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_anti_treatment` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_penggunaan_napza` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_kebosanan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_perintah_halusinasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_hilangnya_kontrol_diri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_seksual_tidak_wajar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_kemarahan_frustasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_ketakutan_perawatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pencegahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total_skor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_level_skor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_tambahan_bunuh_diri` MODIFY COLUMN IF EXISTS `faktor_faktor_pencegahan` text NULL DEFAULT NULL AFTER `dinamis_skortotal`;

ALTER TABLE `penilaian_tambahan_bunuh_diri` DROP FOREIGN KEY IF EXISTS `penilaian_tambahan_bunuh_diri_ibfk_2`;

ALTER TABLE `penilaian_tambahan_bunuh_diri` ADD CONSTRAINT `penilaian_tambahan_bunuh_diri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_tambahan_bunuh_diri`
  MODIFY COLUMN IF EXISTS `id_observation_statik_hidup_sendiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_upaya_suicide` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_keluarga_suicide` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_diagnosa_gangguan_jiwa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_disabilitas_berat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_berpisah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_kehilangan_kerja` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_ide_bunuh_diri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_maksud_suicide` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_stress_berat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_keputusasaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_kejadian_signifikan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_kehilangan_kontrol` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_penggunaan_napza` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pencegahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total_skor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_level_skor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_tambahan_geriatri` DROP FOREIGN KEY IF EXISTS `penilaian_tambahan_geriatri_ibfk_2`;

ALTER TABLE `penilaian_tambahan_geriatri` ADD CONSTRAINT `penilaian_tambahan_geriatri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_tambahan_geriatri`
  MODIFY COLUMN IF EXISTS `id_observation_asal_masuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_masuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anamnesis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_medis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_telinga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_sinus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_antibiotik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_pneumonia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_abses` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_sariawan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_memerlukan_antibiotik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_infeksi_dalam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_immunodefisiensi_primer` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_jenis_kangker` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_immuno_infeksi_oportunistik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tidur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obat_tidur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_olahraga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mobilitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perawatan_diri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aktifitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rasa_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skala_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_tambahan_perilaku_kekerasan` MODIFY COLUMN IF EXISTS `faktor_faktor_pencegahan` text NULL DEFAULT NULL AFTER `dinamis_skortotal`;

ALTER TABLE `penilaian_tambahan_perilaku_kekerasan` DROP FOREIGN KEY IF EXISTS `penilaian_tambahan_perilaku_kekerasan_ibfk_2`;

ALTER TABLE `penilaian_tambahan_perilaku_kekerasan` ADD CONSTRAINT `penilaian_tambahan_perilaku_kekerasan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_tambahan_perilaku_kekerasan`
  MODIFY COLUMN IF EXISTS `id_observation_statik_insiden_kekerasan_baru_ini` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_riwayat_penggunaan_senjata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_laki_laki` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_usia_dibawah_35` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_riwayat_kriminal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_ide_kekerasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_kekerasan_anak_anak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_peran_dalam_hidup` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_penggunaan_napza` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_statik_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_ide_melukai_orang_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_akses_kekerasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_ide_paranoid` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_perintah_halusinasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_frustasi_agitasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_kesenangan_kekerasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_seksual_tidak_wajar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_hilangnya_kontrol_diri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_pengguaan_napza` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dinamis_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pencegahan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total_skor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_level_skor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `diagnosa_terapi_wicara` text NULL DEFAULT NULL AFTER `tanggal`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `diagnosa_medis` text NULL DEFAULT NULL AFTER `diagnosa_terapi_wicara`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `anamnesa` text NOT NULL AFTER `diagnosa_medis`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `aktifitas_oral_menghisap` text NOT NULL AFTER `organ_wicara_fisiologis_faring`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `aktifitas_oral_mengunyah` text NOT NULL AFTER `aktifitas_oral_menghisap`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `aktifitas_oral_meniup` text NOT NULL AFTER `aktifitas_oral_mengunyah`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `kemampuan_artikulasi_subtitusi` text NOT NULL AFTER `aktifitas_oral_meniup`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `kemampuan_artikulasi_omisi` text NOT NULL AFTER `kemampuan_artikulasi_subtitusi`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `kemampuan_artikulasi_distorsi` text NOT NULL AFTER `kemampuan_artikulasi_omisi`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `kemampuan_artikulasi_adisi` text NOT NULL AFTER `kemampuan_artikulasi_distorsi`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `kemampuan_menelan` text NOT NULL AFTER `kemampuan_irama_kelancaran`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `pernafasan` text NOT NULL AFTER `kemampuan_menelan`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `penunjang_medis` text NOT NULL AFTER `tingkat_komunikasi_enkoding_gesture`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `perencanaan_terapi_tujuan` text NOT NULL AFTER `penunjang_medis`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `perencanaan_terapi_program` text NOT NULL AFTER `perencanaan_terapi_tujuan`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `edukasi` text NOT NULL AFTER `perencanaan_terapi_program`;

ALTER TABLE `penilaian_terapi_wicara` MODIFY COLUMN IF EXISTS `tindak_lanjut` text NOT NULL AFTER `edukasi`;

ALTER TABLE `penilaian_terapi_wicara` DROP FOREIGN KEY IF EXISTS `penilaian_terapi_wicara_ibfk_2`;

ALTER TABLE `penilaian_terapi_wicara` ADD CONSTRAINT `penilaian_terapi_wicara_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_terapi_wicara`
  MODIFY COLUMN IF EXISTS `id_observation_anamnesa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_medis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_wicara` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perilaku` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bahasa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anatomis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisiologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aktifitas_oral` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_artikulasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suara` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_menelan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_komunikasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rencana_terapi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penilaian_ulang_nyeri` MODIFY COLUMN IF EXISTS `provokes` enum('-','Proses Penyakit','Benturan','Lain-lain') NOT NULL AFTER `nyeri`;

ALTER TABLE `penilaian_ulang_nyeri` MODIFY COLUMN IF EXISTS `quality` enum('-','Seperti Tertusuk','Berdenyut','Teriris','Tertindih','Tertiban','Lain-lain') NOT NULL AFTER `ket_provokes`;

ALTER TABLE `penilaian_ulang_nyeri` MODIFY COLUMN IF EXISTS `nyeri_hilang` enum('-','Istirahat','Medengar Musik','Minum Obat') NOT NULL AFTER `durasi`;

ALTER TABLE `penilaian_ulang_nyeri` DROP FOREIGN KEY IF EXISTS `penilaian_ulang_nyeri_ibfk_2`;

ALTER TABLE `penilaian_ulang_nyeri` ADD CONSTRAINT `penilaian_ulang_nyeri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `penilaian_ulang_nyeri`
  MODIFY COLUMN IF EXISTS `id_observation_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skala_nyeri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `penjab` ADD COLUMN IF NOT EXISTS `email` varchar(50) NOT NULL DEFAULT '' AFTER `no_telp`;

ALTER TABLE `penjab` ADD COLUMN IF NOT EXISTS `no_npwp` varchar(30) NOT NULL DEFAULT '' AFTER `attn`;

ALTER TABLE `penjab` MODIFY COLUMN IF EXISTS `png_jawab` varchar(50) NOT NULL AFTER `kd_pj`;

ALTER TABLE `penjab` MODIFY COLUMN IF EXISTS `nama_perusahaan` varchar(100) NOT NULL AFTER `png_jawab`;

ALTER TABLE `penyakit` MODIFY COLUMN IF EXISTS `deskripsi_panjang` varchar(300) NULL DEFAULT NULL AFTER `kd_penyakit`;

ALTER TABLE `perencanaan_pemulangan` DROP FOREIGN KEY IF EXISTS `perencanaan_pemulangan_ibfk_2`;

ALTER TABLE `perencanaan_pemulangan` ADD CONSTRAINT `perencanaan_pemulangan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `perencanaan_pemulangan`
  MODIFY COLUMN IF EXISTS `id_observation_rencana_pulang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alasan_masuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pengaruh_ri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_antisipasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bantuan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinggal_sendiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_peralatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perawatan_khusus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebutuhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri_kronis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi_keterampilan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nama_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `permintaan_binrohtal` DROP FOREIGN KEY IF EXISTS `permintaan_binrohtal_ibfk_3`;

ALTER TABLE `permintaan_binrohtal` ADD CONSTRAINT `permintaan_binrohtal_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `permintaan_binrohtal` DROP FOREIGN KEY IF EXISTS `permintaan_binrohtal_ibfk_5`;

ALTER TABLE `permintaan_binrohtal` ADD CONSTRAINT `permintaan_binrohtal_ibfk_5` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `permintaan_lab` DROP FOREIGN KEY IF EXISTS `permintaan_lab_ibfk_2`;

ALTER TABLE `permintaan_lab` ADD CONSTRAINT `permintaan_lab_ibfk_2` FOREIGN KEY IF NOT EXISTS (`dokter_perujuk`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `permintaan_labmb` DROP FOREIGN KEY IF EXISTS `permintaan_labmb_ibfk_1`;

ALTER TABLE `permintaan_labmb` ADD CONSTRAINT `permintaan_labmb_ibfk_1` FOREIGN KEY IF NOT EXISTS (`dokter_perujuk`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `permintaan_labpa` DROP FOREIGN KEY IF EXISTS `permintaan_labpa_ibfk_1`;

ALTER TABLE `permintaan_labpa` ADD CONSTRAINT `permintaan_labpa_ibfk_1` FOREIGN KEY IF NOT EXISTS (`dokter_perujuk`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `permintaan_radiologi` DROP FOREIGN KEY IF EXISTS `permintaan_radiologi_ibfk_3`;

ALTER TABLE `permintaan_radiologi` ADD CONSTRAINT `permintaan_radiologi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`dokter_perujuk`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `permintaan_resep_pulang` DROP FOREIGN KEY IF EXISTS `permintaan_resep_pulang_ibfk_2`;

ALTER TABLE `permintaan_resep_pulang` ADD CONSTRAINT `permintaan_resep_pulang_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `permintaan_stok_obat_pasien` DROP FOREIGN KEY IF EXISTS `permintaan_stok_obat_pasien_ibfk_2`;

ALTER TABLE `permintaan_stok_obat_pasien` ADD CONSTRAINT `permintaan_stok_obat_pasien_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `persetujuan_penundaan_pelayanan` DROP FOREIGN KEY IF EXISTS `persetujuan_penundaan_pelayanan_ibfk_2`;

ALTER TABLE `persetujuan_penundaan_pelayanan` ADD CONSTRAINT `persetujuan_penundaan_pelayanan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `persetujuan_penundaan_pelayanan` DROP FOREIGN KEY IF EXISTS `persetujuan_penundaan_pelayanan_ibfk_3`;

ALTER TABLE `persetujuan_penundaan_pelayanan` ADD CONSTRAINT `persetujuan_penundaan_pelayanan_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `perusahaan_pasien` ADD COLUMN IF NOT EXISTS `email` varchar(50) NULL DEFAULT NULL AFTER `no_telp`;

ALTER TABLE `perusahaan_pasien` ADD COLUMN IF NOT EXISTS `no_npwp` varchar(30) NULL DEFAULT NULL AFTER `email`;

ALTER TABLE `perusahaan_pasien` MODIFY COLUMN IF EXISTS `nama_perusahaan` varchar(120) NULL DEFAULT NULL AFTER `kode_perusahaan`;

ALTER TABLE `piutang` MODIFY COLUMN IF EXISTS `nota_piutang` varchar(40) NOT NULL FIRST;

ALTER TABLE `detailpiutang` ADD CONSTRAINT `detailpiutang_ibfk_1` FOREIGN KEY IF NOT EXISTS (`nota_piutang`) REFERENCES `piutang` ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS `pengajuan_fingerprint_bpjs_smc`  (
  `no_rkm_medis` varchar(15) NOT NULL,
  `no_kartu` varchar(25) NOT NULL,
  `tglsep` date NOT NULL,
  `status_pengajuan` varchar(1000) NULL DEFAULT NULL,
  `status_approval` varchar(1000) NULL DEFAULT NULL,
  `nip` varchar(20) NOT NULL,
  PRIMARY KEY (`no_rkm_medis`,`tglsep`) USING BTREE,
  INDEX `no_kartu`(`no_kartu`) USING BTREE,
  INDEX `tglsep`(`tglsep`) USING BTREE,
  INDEX `nip`(`nip`) USING BTREE,
  CONSTRAINT `pengajuan_fingerprint_bpjs_smc_ibfk_1` FOREIGN KEY (`no_rkm_medis`) REFERENCES `pasien` (`no_rkm_medis`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `pintu_smc`  (
  `kd_pintu` varchar(20) NOT NULL DEFAULT '',
  `nm_pintu` varchar(50) NULL DEFAULT NULL,
  `status` enum('0','1') NOT NULL DEFAULT '1',
  PRIMARY KEY (`kd_pintu`) USING BTREE,
  INDEX `nm_pintu` (`nm_pintu`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `prosedur_pasien` DROP INDEX IF EXISTS `PRIMARY`;

ALTER TABLE `prosedur_pasien` ADD PRIMARY KEY IF NOT EXISTS (`no_rawat`, `kode`, `status`, `prioritas`) USING BTREE;

ALTER TABLE `rawat_inap_drpr` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `rawat_inap_pr` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `rawat_jl_dr` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `rawat_jl_drpr` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `rawat_jl_pr` ADD INDEX IF NOT EXISTS `tgl_perawatan`(`tgl_perawatan`) USING BTREE;

ALTER TABLE `referensi_mobilejkn_bpjs` DROP INDEX IF EXISTS `no_rawat`;

CREATE TABLE IF NOT EXISTS `referensi_mobilejkn_bpjs_taskid_response2`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `no_rawat` varchar(17) NOT NULL,
  `kodebooking` varchar(17) NULL DEFAULT NULL,
  `jenispasien` enum('MobileJKN','Onsite') NULL DEFAULT NULL,
  `taskid` enum('addantrean','batalantrean','addantreanfarmasi','1','2','3','4','5','6','7','99') NULL DEFAULT NULL,
  `request` varchar(5000) NULL DEFAULT NULL,
  `code` varchar(5) NULL DEFAULT NULL,
  `message` varchar(200) NULL DEFAULT NULL,
  `response` varchar(5000) NULL DEFAULT NULL,
  `waktu` datetime NULL DEFAULT NULL,
  `waktu_rs` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `referensi_mobilejkn_bpjs_taskid_response_no_rawat_IDX`(`no_rawat`) USING BTREE,
  INDEX `referensi_mobilejkn_bpjs_taskid_response_waktu_IDX`(`waktu`) USING BTREE,
  INDEX `referensi_mobilejkn_bpjs_taskid_response_kodebooking_IDX`(`kodebooking`) USING BTREE,
  INDEX `referensi_mobilejkn_bpjs_taskid_response_jenispasien_IDX`(`jenispasien`) USING BTREE,
  INDEX `referensi_mobilejkn_bpjs_taskid_response_taskid_IDX`(`taskid`) USING BTREE,
  INDEX `referensi_mobilejkn_bpjs_taskid_response_code_IDX`(`code`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `reg_periksa` MODIFY COLUMN IF EXISTS `stts` enum('Belum','Sudah','Batal','Berkas Diterima','Dirujuk','Meninggal','Dirawat','Pulang Paksa','TTV','Rujuk Internal','Pemeriksaan Penunjang') NULL DEFAULT NULL AFTER `biaya_reg`;

ALTER TABLE `reg_periksa` ADD INDEX IF NOT EXISTS `tgl_registrasi`(`tgl_registrasi`) USING BTREE;

ALTER TABLE `reg_periksa` DROP FOREIGN KEY IF EXISTS `reg_periksa_ibfk_4`;

ALTER TABLE `reg_periksa` ADD CONSTRAINT `reg_periksa_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `rekap_presensi` MODIFY COLUMN IF EXISTS `shift` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `rekonsiliasi_obat` DROP FOREIGN KEY IF EXISTS `rekonsiliasi_obat_ibfk_2`;

ALTER TABLE `rekonsiliasi_obat` ADD CONSTRAINT `rekonsiliasi_obat_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `rekonsiliasi_obat`
  MODIFY COLUMN IF EXISTS `id_observation_saat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `rekonsiliasi_obat_detail_obat`
  MODIFY COLUMN IF EXISTS `id_observation_obat` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `rekonsiliasi_obat_konfirmasi` DROP FOREIGN KEY IF EXISTS `rekonsiliasi_obat_konfirmasi_ibfk_2`;

ALTER TABLE `rekonsiliasi_obat_konfirmasi` ADD CONSTRAINT `rekonsiliasi_obat_konfirmasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `rekonsiliasi_obat_konfirmasi`
  MODIFY COLUMN IF EXISTS `id_observation_diterima` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dikonfirmasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diserahkan` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `resep_dokter` ADD INDEX IF NOT EXISTS resep_dokter_ibfk_3 (`no_resep`, `kode_brng`) USING BTREE;

ALTER TABLE `resep_luar` DROP FOREIGN KEY IF EXISTS `resep_luar_ibfk_2`;

ALTER TABLE `resep_luar` ADD CONSTRAINT `resep_luar_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `resep_obat` ADD COLUMN IF NOT EXISTS `nama_template` varchar(100) NULL DEFAULT NULL AFTER `jam_penyerahan`;

ALTER TABLE `resep_obat` ADD INDEX IF NOT EXISTS `idx_resep_obat_peresepan_status_dokter_perawatan`(`tgl_peresepan`, `status`, `kd_dokter`, `tgl_perawatan`) USING BTREE;

ALTER TABLE `resep_obat` ADD INDEX IF NOT EXISTS `idx_peresepan_desc`(`tgl_peresepan`, `jam_peresepan`) USING BTREE;

ALTER TABLE `resep_obat` ADD INDEX IF NOT EXISTS `idx_nama_template`(`nama_template`) USING BTREE;

ALTER TABLE `resep_obat` DROP FOREIGN KEY IF EXISTS `resep_obat_ibfk_4`;

ALTER TABLE `resep_obat` ADD CONSTRAINT `resep_obat_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `resiko_kerja` MODIFY COLUMN IF EXISTS `nama_resiko` varchar(200) NULL DEFAULT NULL AFTER `kode_resiko`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `diagnosa_utama` varchar(200) NOT NULL AFTER `hasil_laborat`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `diagnosa_sekunder` varchar(200) NOT NULL AFTER `kd_diagnosa_utama`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `diagnosa_sekunder2` varchar(200) NOT NULL AFTER `kd_diagnosa_sekunder`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `diagnosa_sekunder3` varchar(200) NOT NULL AFTER `kd_diagnosa_sekunder2`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `diagnosa_sekunder4` varchar(200) NOT NULL AFTER `kd_diagnosa_sekunder3`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `prosedur_utama` varchar(200) NOT NULL AFTER `kd_diagnosa_sekunder4`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `prosedur_sekunder` varchar(200) NOT NULL AFTER `kd_prosedur_utama`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `prosedur_sekunder2` varchar(200) NOT NULL AFTER `kd_prosedur_sekunder`;

ALTER TABLE `resume_pasien` MODIFY COLUMN IF EXISTS `prosedur_sekunder3` varchar(200) NOT NULL AFTER `kd_prosedur_sekunder2`;

ALTER TABLE `resume_pasien` DROP FOREIGN KEY IF EXISTS `resume_pasien_ibfk_2`;

ALTER TABLE `resume_pasien` ADD CONSTRAINT `resume_pasien_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `resume_pasien`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laborat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kondisi_pulang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur_sekunder` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur_sekunder2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur_sekunder3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_obat_pulang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `diagnosa_utama` varchar(200) NOT NULL AFTER `obat_di_rs`;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `diagnosa_sekunder` varchar(200) NOT NULL AFTER `kd_diagnosa_utama`;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `diagnosa_sekunder2` varchar(200) NOT NULL AFTER `kd_diagnosa_sekunder`;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `diagnosa_sekunder3` varchar(200) NOT NULL AFTER `kd_diagnosa_sekunder2`;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `diagnosa_sekunder4` varchar(200) NOT NULL AFTER `kd_diagnosa_sekunder3`;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `prosedur_utama` varchar(200) NOT NULL AFTER `kd_diagnosa_sekunder4`;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `prosedur_sekunder` varchar(200) NOT NULL AFTER `kd_prosedur_utama`;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `prosedur_sekunder2` varchar(200) NOT NULL AFTER `kd_prosedur_sekunder`;

ALTER TABLE `resume_pasien_ranap` MODIFY COLUMN IF EXISTS `prosedur_sekunder3` varchar(200) NOT NULL AFTER `kd_prosedur_sekunder2`;

ALTER TABLE `resume_pasien_ranap` DROP FOREIGN KEY IF EXISTS `resume_pasien_ranap_ibfk_2`;

ALTER TABLE `resume_pasien_ranap` ADD CONSTRAINT `resume_pasien_ranap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `resume_pasien_ranap`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_awal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jalannya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_laborat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lab_belum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obat_di_rs` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diet` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cara_keluar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keadaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dilanjutkan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_communication_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur_sekunder` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur_sekunder2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur_sekunder3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_obat_pulang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `returjual` DROP FOREIGN KEY IF EXISTS `returjual_ibfk_6`;

ALTER TABLE `returjual` ADD CONSTRAINT `returjual_ibfk_6` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `riwayat_barang_medis` MODIFY COLUMN IF EXISTS `keterangan` varchar(500) NOT NULL AFTER `no_faktur`;

ALTER TABLE `riwayat_barang_medis` ADD INDEX IF NOT EXISTS `riwayat_barang_medis_ibfk_2`(`tanggal`) USING BTREE;

ALTER TABLE `riwayat_barang_medis` ADD INDEX IF NOT EXISTS `riwayat_barang_medis_ibfk_3`(`kode_brng`, `kd_bangsal`, `tanggal` DESC, `jam` DESC) USING BTREE;

ALTER TABLE `rujuk` DROP FOREIGN KEY IF EXISTS `rujuk_ibfk_1`;

ALTER TABLE `rujuk` ADD CONSTRAINT `rujuk_ibfk_1` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `rujukan_internal_poli` DROP FOREIGN KEY IF EXISTS `rujukan_internal_poli_ibfk_2`;

ALTER TABLE `rujukan_internal_poli` ADD CONSTRAINT `rujukan_internal_poli_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `rujukanranap_dokter_rs` DROP FOREIGN KEY IF EXISTS `rujukanranap_dokter_rs_ibfk_1`;

ALTER TABLE `rujukanranap_dokter_rs` ADD CONSTRAINT `rujukanranap_dokter_rs_ibfk_1` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `saran_kesan_lab` MODIFY COLUMN IF EXISTS `saran` varchar(1000) NULL DEFAULT NULL AFTER `jam`;

ALTER TABLE `saran_kesan_lab` MODIFY COLUMN IF EXISTS `kesan` varchar(1000) NULL DEFAULT NULL AFTER `saran`;

CREATE TABLE IF NOT EXISTS `satu_sehat_accession_radiologi_smc`  (
  `noorder` varchar(15) NOT NULL,
  `kd_jenis_prw` varchar(15) NOT NULL,
  `no_acsn` varchar(16) NOT NULL,
  `study_iuid` varchar(64) NULL DEFAULT NULL,
  `worklist_id` varchar(64) NULL DEFAULT NULL,
  `aet_tujuan` varchar(16) NULL DEFAULT NULL,
  `tgl_kirim_worklist` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`noorder`,`kd_jenis_prw`) USING BTREE,
  UNIQUE KEY `satu_sehat_accession_radiologi_smc_no_acsn` (`no_acsn`) USING BTREE,
  INDEX `satu_sehat_accession_radiologi_smc_ibfk_1`(`kd_jenis_prw`) USING BTREE,
  INDEX `satu_sehat_accession_radiologi_smc_ibfk_2`(`noorder`) USING BTREE,
  CONSTRAINT `satu_sehat_accession_radiologi_smc_ibfk_3` FOREIGN KEY (`noorder`, `kd_jenis_prw`) REFERENCES `permintaan_pemeriksaan_radiologi` (`noorder`, `kd_jenis_prw`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_mapping_diet_smc`  (
  `kd_diet` varchar(3) NOT NULL,
  `jenis_code` varchar(20) NULL DEFAULT NULL,
  `jenis_system` varchar(100) NULL DEFAULT NULL,
  `jenis_display` varchar(200) NULL DEFAULT NULL,
  `bentuk_code` varchar(20) NULL DEFAULT NULL,
  `bentuk_system` varchar(100) NULL DEFAULT NULL,
  `bentuk_display` varchar(200) NULL DEFAULT NULL,
  PRIMARY KEY (`kd_diet`) USING BTREE,
  CONSTRAINT `satu_sehat_mapping_diet_smc_ibfk_1` FOREIGN KEY (`kd_diet`) REFERENCES `diet` (`kd_diet`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `satu_sehat_mapping_radiologi` MODIFY COLUMN IF EXISTS `code` varchar(20) NOT NULL AFTER `kd_jenis_prw`;

ALTER TABLE `satu_sehat_mapping_radiologi` MODIFY COLUMN IF EXISTS `display` varchar(200) NOT NULL AFTER `system`;

ALTER TABLE `satu_sehat_mapping_radiologi` MODIFY COLUMN IF EXISTS `sampel_code` varchar(20) NOT NULL AFTER `display`;

ALTER TABLE `satu_sehat_mapping_radiologi` MODIFY COLUMN IF EXISTS `sampel_display` varchar(200) NOT NULL AFTER `sampel_system`;

ALTER TABLE `satu_sehat_mapping_obat` MODIFY COLUMN IF EXISTS `obat_display` varchar(500) NULL DEFAULT NULL AFTER `obat_system`;

CREATE TABLE IF NOT EXISTS `satu_sehat_nutritionorder_smc`  (
  `no_rawat` varchar(17) NOT NULL,
  `tanggal` date NOT NULL,
  `kd_diet` varchar(3) NOT NULL,
  `id_nutritionorder` varchar(40) NOT NULL,
  PRIMARY KEY (`no_rawat`, `tanggal`, `kd_diet`) USING BTREE,
  INDEX `satu_sehat_nutritionorder_smc_ibfk_2`(`kd_diet`) USING BTREE,
  CONSTRAINT `satu_sehat_nutritionorder_smc_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `reg_periksa` (`no_rawat`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `satu_sehat_nutritionorder_smc_ibfk_2` FOREIGN KEY (`kd_diet`) REFERENCES `diet` (`kd_diet`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_denominator`  (
  `code` varchar(30) NOT NULL,
  `display` varchar(100) NULL DEFAULT NULL,
  `definition` varchar(400) NULL DEFAULT NULL,
  `status` varchar(10) NULL DEFAULT NULL,
  `system` varchar(100) NOT NULL,
  PRIMARY KEY (`code`, `system`) USING BTREE,
  INDEX `satu_sehat_referensi_denominator_obat_display_ibfk_1`(`display`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_lab_loinc`  (
  `code` varchar(30) NOT NULL,
  `system` varchar(100) NOT NULL,
  `display` varchar(300) NULL DEFAULT NULL,
  PRIMARY KEY (`code`, `system`) USING BTREE,
  INDEX `display`(`display`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_lab_snomed`  (
  `code` varchar(40) NOT NULL,
  `system` varchar(100) NOT NULL,
  `display` varchar(600) NULL DEFAULT NULL,
  PRIMARY KEY (`code`, `system`) USING BTREE,
  INDEX `display`(`display`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_numerator`  (
  `code` varchar(30) NOT NULL,
  `display` varchar(200) NULL DEFAULT NULL,
  `system` varchar(100) NOT NULL,
  PRIMARY KEY (`code`, `display`) USING BTREE,
  INDEX `satu_sehat_referensi_numerator_obat_display_ibfk_1`(`display`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_patient`  (
  `no_ktp` varchar(20) NOT NULL,
  `patient_ihs_number` varchar(20) NOT NULL,
  PRIMARY KEY (`no_ktp`, `patient_ihs_number`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_practitioneer`  (
  `no_ktp` varchar(20) NOT NULL,
  `practition_his_number` varchar(20) NOT NULL,
  PRIMARY KEY (`no_ktp`, `practition_his_number`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_radiologi_loinc`  (
  `code` varchar(30) NOT NULL,
  `system` varchar(100) NOT NULL,
  `display` varchar(300) NULL DEFAULT NULL,
  PRIMARY KEY (`code`, `system`) USING BTREE,
  INDEX `display`(`display`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_radiologi_snomed`  (
  `code` varchar(30) NOT NULL,
  `system` varchar(100) NOT NULL,
  `display` varchar(300) NULL DEFAULT NULL,
  PRIMARY KEY (`code`, `system`) USING BTREE,
  INDEX `display`(`display`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `satu_sehat_referensi_route`  (
  `code` varchar(30) NOT NULL,
  `display` varchar(100) NULL DEFAULT NULL,
  `keterangan` text NULL DEFAULT NULL,
  `system` varchar(100) NOT NULL,
  PRIMARY KEY (`code`, `system`) USING BTREE,
  INDEX `satu_sehat_referensi_route_display_ibfk_1`(`display`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `set_akses_edit_sementara`  (
  `id_user` varchar(700) NOT NULL,
  `tgl_selesai` datetime NOT NULL,
  PRIMARY KEY (`id_user`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `set_akun2` MODIFY COLUMN IF EXISTS `Piutang_Jasa_Perusahaan` varchar(15) NULL DEFAULT NULL AFTER `Kontra_Hibah_Dapur`;

ALTER TABLE `set_akun2` MODIFY COLUMN IF EXISTS `Pendapatan_Piutang_Jasa_Perusahaan` varchar(15) NULL DEFAULT NULL AFTER `Piutang_Jasa_Perusahaan`;

CREATE TABLE IF NOT EXISTS `set_aturan_password_smc`  (
  `panjang_minimal` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `huruf_besar` enum('Yes','No') NOT NULL DEFAULT 'No',
  `huruf_kecil` enum('Yes','No') NOT NULL DEFAULT 'No',
  `angka` enum('Yes','No') NOT NULL DEFAULT 'No',
  `simbol` enum('Yes','No') NOT NULL DEFAULT 'No',
  `hari_peringatan` smallint(5) UNSIGNED NOT NULL DEFAULT 0
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `set_filter_jenis_resep_obat_ralan`  (
  `kd_poli` char(5) NOT NULL,
  `kd_pj` char(3) NOT NULL,
  `kdjns` char(4) NOT NULL,
  PRIMARY KEY (`kd_poli`, `kd_pj`, `kdjns`) USING BTREE,
  INDEX `set_filter_jenis_resep_obat_ralan_kd_pj_ibfk1`(`kd_pj`) USING BTREE,
  INDEX `set_filter_jenis_resep_obat_ralan_kdjns_ibfk1`(`kdjns`) USING BTREE,
  CONSTRAINT `set_filter_jenis_resep_obat_ralan_kd_pj_ibfk1` FOREIGN KEY (`kd_pj`) REFERENCES `penjab` (`kd_pj`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `set_filter_jenis_resep_obat_ralan_kd_poli_ibfk1` FOREIGN KEY (`kd_poli`) REFERENCES `poliklinik` (`kd_poli`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `set_filter_jenis_resep_obat_ralan_kdjns_ibfk1` FOREIGN KEY (`kdjns`) REFERENCES `jenis` (`kdjns`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `set_filter_jenis_resep_obat_ranap`  (
  `kd_bangsal` char(5) NOT NULL,
  `kd_pj` char(3) NOT NULL,
  `kdjns` char(4) NOT NULL,
  PRIMARY KEY (`kd_bangsal`, `kd_pj`, `kdjns`) USING BTREE,
  INDEX `set_filter_jenis_resep_obat_ranap_kd_pj_ibfk1`(`kd_pj`) USING BTREE,
  INDEX `set_filter_jenis_resep_obat_ranap_kdjns_ibfk1`(`kdjns`) USING BTREE,
  CONSTRAINT `set_filter_jenis_resep_obat_ranap_kd_bangsal_ibfk1` FOREIGN KEY (`kd_bangsal`) REFERENCES `bangsal` (`kd_bangsal`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `set_filter_jenis_resep_obat_ranap_kd_pj_ibfk1` FOREIGN KEY (`kd_pj`) REFERENCES `penjab` (`kd_pj`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `set_filter_jenis_resep_obat_ranap_kdjns_ibfk1` FOREIGN KEY (`kdjns`) REFERENCES `jenis` (`kdjns`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `set_harga_non_medis_smc`  (
  `hargadasar` enum('Harga Beli','Harga Diskon') NOT NULL,
  `ppn` enum('Yes','No') NOT NULL
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `set_kode_shift_smc`  (
  `shift` varchar(15) NOT NULL,
  `kode_shift` varchar(5) NOT NULL,
  PRIMARY KEY (`kode_shift`) USING BTREE,
  UNIQUE INDEX `shift`(`shift`) USING BTREE,
  CONSTRAINT `set_kode_shift_smc_ibfk_1` FOREIGN KEY (`kode_shift`) REFERENCES `jam_masuk_smc` (`kode_shift`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `set_pintu_smc`  (
  `kd_pintu` varchar(20) NOT NULL DEFAULT '',
  `kd_dokter` varchar(20) NOT NULL,
  `kd_poli` char(5) NOT NULL,
  PRIMARY KEY (`kd_pintu`, `kd_dokter`, `kd_poli`) USING BTREE,
  CONSTRAINT `set_pintu_smc_ibfk_1` FOREIGN KEY (`kd_pintu`) REFERENCES `pintu_smc` (`kd_pintu`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `set_pintu_smc_ibfk_2` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `set_pintu_smc_ibfk_3` FOREIGN KEY (`kd_poli`) REFERENCES `poliklinik` (`kd_poli`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `set_validasi_registrasi` MODIFY COLUMN IF EXISTS `wajib_closing_kasir` enum('Yes','Peringatan di hari yang sama','No') NULL DEFAULT NULL FIRST;

ALTER TABLE `setting` ADD COLUMN IF NOT EXISTS `pemberlakuan_2x24_jam` enum('Yes','No') NULL DEFAULT NULL AFTER `logo`;

ALTER TABLE `setting` ADD COLUMN IF NOT EXISTS `sistem_import_koding` enum('','IDRG','INA-CBG') NULL DEFAULT NULL AFTER `pemberlakuan_2x24_jam`;

ALTER TABLE `setting` ADD COLUMN IF NOT EXISTS `kode_ppkapotek` varchar(15) NULL DEFAULT NULL AFTER `sistem_import_koding`;

ALTER TABLE `setting` ADD COLUMN IF NOT EXISTS `tgl_cutoff_gaji` tinyint(2) UNSIGNED NULL DEFAULT NULL AFTER `kode_ppkapotek`;

ALTER TABLE `signin_sebelum_anestesi` DROP FOREIGN KEY IF EXISTS `signin_sebelum_anestesi_ibfk_2`;

ALTER TABLE `signin_sebelum_anestesi` ADD CONSTRAINT `signin_sebelum_anestesi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip_perawat_ok`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `signin_sebelum_anestesi` DROP FOREIGN KEY IF EXISTS `signin_sebelum_anestesi_ibfk_3`;

ALTER TABLE `signin_sebelum_anestesi` ADD CONSTRAINT `signin_sebelum_anestesi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter_anestesi`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `signin_sebelum_anestesi` DROP FOREIGN KEY IF EXISTS `signin_sebelum_anestesi_ibfk_4`;

ALTER TABLE `signin_sebelum_anestesi` ADD CONSTRAINT `signin_sebelum_anestesi_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter_bedah`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `signin_sebelum_anestesi`
  MODIFY COLUMN IF EXISTS `id_observation_sncn` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_bedah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_identitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penandaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aspirasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kehilangan_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesiapan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `signout_sebelum_menutup_luka` DROP FOREIGN KEY IF EXISTS `signout_sebelum_menutup_luka_ibfk_2`;

ALTER TABLE `signout_sebelum_menutup_luka` ADD CONSTRAINT `signout_sebelum_menutup_luka_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip_perawat_ok`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `signout_sebelum_menutup_luka` DROP FOREIGN KEY IF EXISTS `signout_sebelum_menutup_luka_ibfk_3`;

ALTER TABLE `signout_sebelum_menutup_luka` ADD CONSTRAINT `signout_sebelum_menutup_luka_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter_anestesi`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `signout_sebelum_menutup_luka` DROP FOREIGN KEY IF EXISTS `signout_sebelum_menutup_luka_ibfk_4`;

ALTER TABLE `signout_sebelum_menutup_luka` ADD CONSTRAINT `signout_sebelum_menutup_luka_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter_bedah`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `signout_sebelum_menutup_luka`
  MODIFY COLUMN IF EXISTS `id_observation_sncn` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_bedah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_verbal_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_verbal_kasa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_verbal_instrumen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_verbal_alat_tajam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_specimen_label` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_specimen_formulir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinjau_bedah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinjau_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tinjau_ok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pemulihan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skdp_bpjs` DROP FOREIGN KEY IF EXISTS `skdp_bpjs_ibfk_2`;

ALTER TABLE `skdp_bpjs` ADD CONSTRAINT `skdp_bpjs_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skor_aldrette_pasca_anestesi` DROP FOREIGN KEY IF EXISTS `skor_aldrette_pasca_anestesi_ibfk_2`;

ALTER TABLE `skor_aldrette_pasca_anestesi` ADD CONSTRAINT `skor_aldrette_pasca_anestesi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skor_aldrette_pasca_anestesi` DROP FOREIGN KEY IF EXISTS `skor_aldrette_pasca_anestesi_ibfk_3`;

ALTER TABLE `skor_aldrette_pasca_anestesi` ADD CONSTRAINT `skor_aldrette_pasca_anestesi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skor_aldrette_pasca_anestesi`
  MODIFY COLUMN IF EXISTS `id_observation_aktivitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_respirasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tekanan_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_warna_kulit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_instruksi` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skor_bromage_pasca_anestesi` DROP FOREIGN KEY IF EXISTS `skor_bromage_pasca_anestesi_ibfk_2`;

ALTER TABLE `skor_bromage_pasca_anestesi` ADD CONSTRAINT `skor_bromage_pasca_anestesi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skor_bromage_pasca_anestesi` DROP FOREIGN KEY IF EXISTS `skor_bromage_pasca_anestesi_ibfk_3`;

ALTER TABLE `skor_bromage_pasca_anestesi` ADD CONSTRAINT `skor_bromage_pasca_anestesi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skor_bromage_pasca_anestesi`
  MODIFY COLUMN IF EXISTS `id_observation_bromage` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_instruksi` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skor_steward_pasca_anestesi` DROP FOREIGN KEY IF EXISTS `skor_steward_pasca_anestesi_ibfk_2`;

ALTER TABLE `skor_steward_pasca_anestesi` ADD CONSTRAINT `skor_steward_pasca_anestesi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skor_steward_pasca_anestesi` DROP FOREIGN KEY IF EXISTS `skor_steward_pasca_anestesi_ibfk_3`;

ALTER TABLE `skor_steward_pasca_anestesi` ADD CONSTRAINT `skor_steward_pasca_anestesi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skor_steward_pasca_anestesi`
  MODIFY COLUMN IF EXISTS `id_observation_kesadaran` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernapasan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gerakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_instruksi` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_adiksi_nikotin` DROP FOREIGN KEY IF EXISTS `skrining_adiksi_nikotin_ibfk_2`;

ALTER TABLE `skrining_adiksi_nikotin` ADD CONSTRAINT `skrining_adiksi_nikotin_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_adiksi_nikotin`
  MODIFY COLUMN IF EXISTS `id_observation_rokok_dihisap` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_menyalakan_rokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tidak_rela` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jam_pertama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rasa_ingin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sakit_berat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skala_motivasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_anemia` DROP FOREIGN KEY IF EXISTS `skrining_anemia_ibfk_2`;

ALTER TABLE `skrining_anemia` ADD CONSTRAINT `skrining_anemia_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_anemia`
  MODIFY COLUMN IF EXISTS `id_observation_mudah_lelah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_buah_sayur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_protein_hewani` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_masalah_pubertas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_ims` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kekerasan_seksual` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sudah_menstruasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gangguan_menstruasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tambah_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kelainan_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluarga_thalasemia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rambut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kulit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bekas_suntikan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kuku` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tanda_klinis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jenis_anemia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_curb65` DROP FOREIGN KEY IF EXISTS `skrining_curb65_ibfk_2`;

ALTER TABLE `skrining_curb65` ADD CONSTRAINT `skrining_curb65_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_curb65`
  MODIFY COLUMN IF EXISTS `id_observation_confusion` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_urea` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_respiratory_rate` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_blood_pressure` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_diabetes_melitus` DROP FOREIGN KEY IF EXISTS `skrining_diabetes_melitus_ibfk_2`;

ALTER TABLE `skrining_diabetes_melitus` ADD CONSTRAINT `skrining_diabetes_melitus_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_diabetes_melitus`
  MODIFY COLUMN IF EXISTS `id_observation_sering_lapar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sering_haus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sering_bak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penurunan_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_dm` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_dm_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_alkohol_rokok_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_makan_manis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aktivitas_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_istirahat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_buah_sayur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klasifikasi_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gds` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gdp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_frailty_syndrome` DROP FOREIGN KEY IF EXISTS `skrining_frailty_syndrome_ibfk_2`;

ALTER TABLE `skrining_frailty_syndrome` ADD CONSTRAINT `skrining_frailty_syndrome_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_frailty_syndrome`
  MODIFY COLUMN IF EXISTS `id_observation_resistensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aktivitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tidak_pernah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kanker` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gagal_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ginjal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri_dada` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_serangan_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_stroke` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_asma` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nyeri_sendi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_paru_kronis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hipertensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diabetes` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_skor_penyakit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usaha_berjalan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_berat_badan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_gizi` DROP FOREIGN KEY IF EXISTS `skrining_gizi_ibfk_2`;

ALTER TABLE `skrining_gizi` ADD CONSTRAINT `skrining_gizi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_gizi`
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_must_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_must_penurunan_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_must_penyakit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_gizi_kehamilan` DROP FOREIGN KEY IF EXISTS `skrining_gizi_kehamilan_ibfk_2`;

ALTER TABLE `skrining_gizi_kehamilan` ADD CONSTRAINT `skrining_gizi_kehamilan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_gizi_kehamilan`
  MODIFY COLUMN IF EXISTS `id_observation_gizi_asupan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gizi_metabolisme` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gizi_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gizi_hb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_hipertensi` DROP FOREIGN KEY IF EXISTS `skrining_hipertensi_ibfk_2`;

ALTER TABLE `skrining_hipertensi` ADD CONSTRAINT `skrining_hipertensi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_hipertensi`
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_hipertensi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_alkohol_rokok_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_makan_asin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aktivitas_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_istirahat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_buah_sayur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klasifikasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sistole` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_diastole` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_indra_pendengaran` DROP FOREIGN KEY IF EXISTS `skrining_indra_pendengaran_ibfk_2`;

ALTER TABLE `skrining_indra_pendengaran` ADD CONSTRAINT `skrining_indra_pendengaran_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_indra_pendengaran`
  MODIFY COLUMN IF EXISTS `id_observation_curiga_tuli` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rujuk_tuli` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_presbikusis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tes_bisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_congek` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rujuk_congek` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_serumen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rujuk_serumen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_instrumen_acrs` DROP FOREIGN KEY IF EXISTS `skrining_instrumen_acrs_ibfk_2`;

ALTER TABLE `skrining_instrumen_acrs` ADD CONSTRAINT `skrining_instrumen_acrs_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_instrumen_acrs`
  MODIFY COLUMN IF EXISTS `id_observation_acrs1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_acrs10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_instrumen_amt` DROP FOREIGN KEY IF EXISTS `skrining_instrumen_amt_ibfk_2`;

ALTER TABLE `skrining_instrumen_amt` ADD CONSTRAINT `skrining_instrumen_amt_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_instrumen_amt`
  MODIFY COLUMN IF EXISTS `id_observation_amt1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_amt10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_instrumen_esat` DROP FOREIGN KEY IF EXISTS `skrining_instrumen_esat_ibfk_2`;

ALTER TABLE `skrining_instrumen_esat` ADD CONSTRAINT `skrining_instrumen_esat_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_instrumen_esat`
  MODIFY COLUMN IF EXISTS `id_observation_esat1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_esat10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_catatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_instrumen_sdq` DROP FOREIGN KEY IF EXISTS `skrining_instrumen_sdq_ibfk_2`;

ALTER TABLE `skrining_instrumen_sdq` ADD CONSTRAINT `skrining_instrumen_sdq_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_instrumen_sdq`
  MODIFY COLUMN IF EXISTS `id_observation_sdq1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq11` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq12` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq13` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq14` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq15` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq16` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq17` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq18` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq19` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq20` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq21` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq22` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq23` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq24` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sdq25` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_emosional` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perilaku` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hiperaktivitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_teman_sebaya` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kekuatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesulitan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_instrumen_srq` DROP FOREIGN KEY IF EXISTS `skrining_instrumen_srq_ibfk_2`;

ALTER TABLE `skrining_instrumen_srq` ADD CONSTRAINT `skrining_instrumen_srq_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_instrumen_srq`
  MODIFY COLUMN IF EXISTS `id_observation_srq1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq11` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq12` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq13` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq14` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq15` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq16` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq17` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq18` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq19` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_srq20` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_kanker_kolorektal` DROP FOREIGN KEY IF EXISTS `skrining_kanker_kolorektal_ibfk_2`;

ALTER TABLE `skrining_kanker_kolorektal` ADD CONSTRAINT `skrining_kanker_kolorektal_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_kanker_kolorektal`
  MODIFY COLUMN IF EXISTS `id_observation_polip` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bab_berdarah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_reseksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_colok_dubur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_darah_samar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rujuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_kekerasan_pada_perempuan` DROP FOREIGN KEY IF EXISTS `skrining_kekerasan_pada_perempuan_ibfk_2`;

ALTER TABLE `skrining_kekerasan_pada_perempuan` ADD CONSTRAINT `skrining_kekerasan_pada_perempuan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_kekerasan_pada_perempuan`
  MODIFY COLUMN IF EXISTS `id_observation_menggambarkan_hubungan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_berdebat_dengan_pasangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pertengkaran_membuat_sedih` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pertengkaran_menghasilkan_pukulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernah_merasa_takut_dengan_pasangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pasangan_melecehkan_secara_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pasangan_melecehkan_secara_imosional` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pasangan_melecehkan_secara_seksual` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_kesehatan_gigi_mulut_balita` DROP FOREIGN KEY IF EXISTS `skrining_kesehatan_gigi_mulut_balita_ibfk_2`;

ALTER TABLE `skrining_kesehatan_gigi_mulut_balita` ADD CONSTRAINT `skrining_kesehatan_gigi_mulut_balita_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_kesehatan_gigi_mulut_balita`
  MODIFY COLUMN IF EXISTS `id_observation_pernah_periksa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sudah_tumbuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jumlah_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebersihan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_susu_botol` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mengemil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sikat_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mengemut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lidah_kotor` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_celah_bibir` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_kesehatan_gigi_mulut_dewasa` DROP FOREIGN KEY IF EXISTS `skrining_kesehatan_gigi_mulut_dewasa_ibfk_2`;

ALTER TABLE `skrining_kesehatan_gigi_mulut_dewasa` ADD CONSTRAINT `skrining_kesehatan_gigi_mulut_dewasa_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_kesehatan_gigi_mulut_dewasa`
  MODIFY COLUMN IF EXISTS `id_observation_kontrol_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gigi_bungsu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gigi_hilang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gigi_berlubang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_kesehatan_gigi_mulut_lansia` DROP FOREIGN KEY IF EXISTS `skrining_kesehatan_gigi_mulut_lansia_ibfk_2`;

ALTER TABLE `skrining_kesehatan_gigi_mulut_lansia` ADD CONSTRAINT `skrining_kesehatan_gigi_mulut_lansia_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_kesehatan_gigi_mulut_lansia`
  MODIFY COLUMN IF EXISTS `id_observation_kontrol_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pola_makan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sikat_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gigi_palsu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gigi_berfungsi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mukosa_mulut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_kesehatan_gigi_mulut_remaja` DROP FOREIGN KEY IF EXISTS `skrining_kesehatan_gigi_mulut_remaja_ibfk_2`;

ALTER TABLE `skrining_kesehatan_gigi_mulut_remaja` ADD CONSTRAINT `skrining_kesehatan_gigi_mulut_remaja_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_kesehatan_gigi_mulut_remaja`
  MODIFY COLUMN IF EXISTS `id_observation_pernah_periksa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jumlah_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kebersihan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_berlubang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gusi_berdarah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_karang_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gigi_tidak_teratur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sikat_gigi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sariawan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_kesehatan_penglihatan` DROP FOREIGN KEY IF EXISTS `skrining_kesehatan_penglihatan_ibfk_2`;

ALTER TABLE `skrining_kesehatan_penglihatan` ADD CONSTRAINT `skrining_kesehatan_penglihatan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_kesehatan_penglihatan`
  MODIFY COLUMN IF EXISTS `id_observation_mata_luar` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tajam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_buta_warna` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kacamata` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_visus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_refraksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rujuk_refraksi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_katarak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rujuk_katarak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_nutrisi_anak` DROP FOREIGN KEY IF EXISTS `skrining_nutrisi_anak_ibfk_2`;

ALTER TABLE `skrining_nutrisi_anak` ADD CONSTRAINT `skrining_nutrisi_anak_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_nutrisi_anak`
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_strong_kurus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_strong_penurunan_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_strong_asupan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_strong_penyakit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dietisien` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_nutrisi_dewasa` DROP FOREIGN KEY IF EXISTS `skrining_nutrisi_dewasa_ibfk_2`;

ALTER TABLE `skrining_nutrisi_dewasa` ADD CONSTRAINT `skrining_nutrisi_dewasa_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_nutrisi_dewasa`
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mst1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mst2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_nutrisi_lansia` DROP FOREIGN KEY IF EXISTS `skrining_nutrisi_lansia_ibfk_2`;

ALTER TABLE `skrining_nutrisi_lansia` ADD CONSTRAINT `skrining_nutrisi_lansia_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_nutrisi_lansia`
  MODIFY COLUMN IF EXISTS `id_observation_alergi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mna_asupan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mna_penurunan_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mna_mobilitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mna_psikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mna_neuropsikologis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mna_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spo2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_nutrisi_lansia` MODIFY COLUMN IF EXISTS `nilai4` enum('0','1','2') NOT NULL AFTER `sg4`;

ALTER TABLE `skrining_obesitas` DROP FOREIGN KEY IF EXISTS `skrining_obesitas_ibfk_2`;

ALTER TABLE `skrining_obesitas` ADD CONSTRAINT `skrining_obesitas_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_obesitas`
  MODIFY COLUMN IF EXISTS `id_observation_makan_manis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_aktivitas_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_istirahat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_alkohol_rokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_steroid` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lingkar_pinggang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_klasifikasi_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_lp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_obesitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_perilaku_merokok_sekolah_remaja` DROP FOREIGN KEY IF EXISTS `skrining_perilaku_merokok_sekolah_remaja_ibfk_2`;

ALTER TABLE `skrining_perilaku_merokok_sekolah_remaja` ADD CONSTRAINT `skrining_perilaku_merokok_sekolah_remaja_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_perilaku_merokok_sekolah_remaja`
  MODIFY COLUMN IF EXISTS `id_observation_sekolah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kelas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_status_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jumlah_rokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jenis_rokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usia_mulai` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alasan_mulai` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lama_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_cara_mendapat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ingin_berhenti` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alasan_berhenti` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tahu_dampak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dampak_diketahui` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pintu_narkoba` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lihat_merokok_sekolah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perokok_sekolah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluarga_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_teman_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_co` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_pneumonia_severity_index` DROP FOREIGN KEY IF EXISTS `skrining_pneumonia_severity_index_ibfk_2`;

ALTER TABLE `skrining_pneumonia_severity_index` ADD CONSTRAINT `skrining_pneumonia_severity_index_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_pneumonia_severity_index`
  MODIFY COLUMN IF EXISTS `id_observation_umur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_panti` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gagal_jantung` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penyakit_hati` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penyakit_ginjal` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kanker` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_serebrovaskuler` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_disorientasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_napas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sistolik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ph` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_natrium` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bun` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pao` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_glukosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_efusi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hematokrit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_interpretasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rekomendasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_pneumonia_severity_index` MODIFY COLUMN IF EXISTS `skor_interpretasi` enum('Ditentukan Algoritma Awal','?70','71–90','91–130','>130','<=70') NULL DEFAULT NULL AFTER `kelas`;

ALTER TABLE `skrining_puma` DROP FOREIGN KEY IF EXISTS `skrining_puma_ibfk_2`;

ALTER TABLE `skrining_puma` ADD CONSTRAINT `skrining_puma_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_puma`
  MODIFY COLUMN IF EXISTS `id_observation_jk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_usia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernah_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_jumlah_rokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lama_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_napas_pendek` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dahak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_batuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_spirometri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_rawat_jalan` DROP FOREIGN KEY IF EXISTS `skrining_rawat_jalan_ibfk_2`;

ALTER TABLE `skrining_rawat_jalan` ADD CONSTRAINT `skrining_rawat_jalan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_risiko_kanker_paru` DROP FOREIGN KEY IF EXISTS `skrining_risiko_kanker_paru_ibfk_2`;

ALTER TABLE `skrining_risiko_kanker_paru` ADD CONSTRAINT `skrining_risiko_kanker_paru_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_risiko_kanker_paru`
  MODIFY COLUMN IF EXISTS `id_observation_jenis_kelamin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_umur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pernah_kanker` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluarga_kanker` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_rokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_karsinogen` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_polusi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rumah_tidak_sehat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_paru_kronik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_risiko_kanker_payudara` DROP FOREIGN KEY IF EXISTS `skrining_risiko_kanker_payudara_ibfk_2`;

ALTER TABLE `skrining_risiko_kanker_payudara` ADD CONSTRAINT `skrining_risiko_kanker_payudara_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_risiko_kanker_payudara`
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal11` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal12` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal13` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_awal14` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi9` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi10` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi11` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi12` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_tinggi13` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecurigaan_ganas1` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecurigaan_ganas2` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecurigaan_ganas3` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecurigaan_ganas4` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecurigaan_ganas5` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecurigaan_ganas6` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecurigaan_ganas7` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kecurigaan_ganas8` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_total` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil_sadanis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindak_lanjut_sadanis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_risiko_kanker_serviks` DROP FOREIGN KEY IF EXISTS `skrining_risiko_kanker_serviks_ibfk_2`;

ALTER TABLE `skrining_risiko_kanker_serviks` ADD CONSTRAINT `skrining_risiko_kanker_serviks_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_risiko_kanker_serviks`
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_keluarga` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_sendiri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kurang_fisik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gula` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_garam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lemak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_buah_sayur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_alkohol` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_iva` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_tbc` DROP FOREIGN KEY IF EXISTS `skrining_tbc_ibfk_2`;

ALTER TABLE `skrining_tbc` ADD CONSTRAINT `skrining_tbc_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_tbc`
  MODIFY COLUMN IF EXISTS `id_observation_klasifikasi_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_risiko_lp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kontak` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_terdiagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_berobat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_malnutrisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_merokok` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_dm` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_odhiv` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lansia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ibu_hamil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_wbp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kumuh` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_abnormalitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_batuk` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb_turun` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_demam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keringat_malam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gejala_lain` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_bb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tb` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_imt` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lp` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_thalassemia` DROP FOREIGN KEY IF EXISTS `skrining_thalassemia_ibfk_2`;

ALTER TABLE `skrining_thalassemia` ADD CONSTRAINT `skrining_thalassemia_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_thalassemia`
  MODIFY COLUMN IF EXISTS `id_observation_transfusi_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_saudara_thalassemia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rutin_transfusi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tumbuh_kembang_terlambat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_anemia` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ikterus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perut_buncit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gizi_kurang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_facies_cooley` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_perawakan_pendek` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hiperpigmentasi_kulit` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hemoglobin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mvc` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mchc` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_darah_tepi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_tindak_lanjut` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `skrining_tolac` DROP FOREIGN KEY IF EXISTS `skrining_tolac_ibfk_2`;

ALTER TABLE `skrining_tolac` ADD CONSTRAINT `skrining_tolac_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `skrining_tolac`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_gpa` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_riwayat_sc` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_pervaginam` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tbj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_presentasi_janin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_inklusi_riwayat_sc` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_inklusi_panggul` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_inklusi_janin` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_inklusi_tbj` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_eksklusi_klasik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_eksklusi_sc2x` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_eksklusi_plasenta` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_edukasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keterangan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

CREATE TABLE IF NOT EXISTS `smc_master_masalah_keperawatan`  (
  `menu` varchar(50) NOT NULL,
  `kode_masalah` varchar(3) NOT NULL,
  `nama_masalah` varchar(100) NULL DEFAULT NULL,
  PRIMARY KEY (`menu`,`kode_masalah`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `smc_master_rencana_keperawatan`  (
  `menu` varchar(50) NOT NULL,
  `kode_masalah` varchar(3) NOT NULL,
  `kode_rencana` varchar(3) NOT NULL,
  `rencana_keperawatan` varchar(1000) NOT NULL,
  PRIMARY KEY (`menu`,`kode_masalah`,`kode_rencana`) USING BTREE,
  CONSTRAINT `smc_master_rencana_keperawatan_ibfk_1` FOREIGN KEY (`menu`,`kode_masalah`) REFERENCES `smc_master_masalah_keperawatan` (`menu`,`kode_masalah`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `smc_pengkajian_tindakan_invasif_non_bedah`  (
  `no_rawat` varchar(17) NOT NULL,
  `tanggal` datetime NOT NULL,
  `nip` varchar(20) DEFAULT NULL,
  `diagnosa` varchar(200) DEFAULT NULL,
  `rencana_tindakan` varchar(200) DEFAULT NULL,
  `status_fungsional` varchar(200) DEFAULT NULL,
  `keluhan_utama` text DEFAULT NULL,
  `status_psiko` varchar(50) DEFAULT NULL,
  `ket_psiko` varchar(200) DEFAULT NULL,
  `rpd` text DEFAULT NULL,
  `sistem_pernapasan` varchar(50) DEFAULT NULL,
  `ket_sistem_pernapasan` varchar(200) DEFAULT NULL,
  `muntah_darah` varchar(50) DEFAULT NULL,
  `bab` varchar(50) DEFAULT NULL,
  `urine` varchar(10) DEFAULT NULL,
  `antiplatelet` enum('Tidak','Ya') NOT NULL,
  `lama_antiplatelet` varchar(50) DEFAULT NULL,
  `beta_blocker` enum('Tidak','Ya') NOT NULL,
  `lama_beta_blocker` varchar(50) DEFAULT NULL,
  `simarc` enum('Tidak','Ya') NOT NULL,
  `lama_simarc` varchar(50) DEFAULT NULL,
  `riwayat_alergi` varchar(40) DEFAULT NULL,
  `tb` varchar(10) DEFAULT NULL,
  `bb` varchar(10) DEFAULT NULL,
  `td` varchar(15) DEFAULT NULL,
  `io2` varchar(10) DEFAULT NULL,
  `nadi` varchar(10) DEFAULT NULL,
  `suhu` varchar(10) DEFAULT NULL,
  `pernapasan` varchar(10) DEFAULT NULL,
  `radialis_kanan` enum('Adekuat','Tidak Adekuat') NOT NULL,
  `radialis_kiri` enum('Adekuat','Tidak Adekuat') DEFAULT NULL,
  `pedis_kanan` enum('Adekuat','Tidak Adekuat') DEFAULT NULL,
  `pedis_kiri` enum('Adekuat','Tidak Adekuat') DEFAULT NULL,
  `penilaian_nyeri` enum('Tidak Ada Nyeri','Nyeri Akut','Nyeri Kronis') NOT NULL,
  `penilaian_nyeri_pencetus` varchar(50) NOT NULL,
  `penilaian_nyeri_kualitas` varchar(50) NOT NULL,
  `penilaian_nyeri_lokasi` varchar(50) NOT NULL,
  `penilaian_nyeri_penjalaran` varchar(50) NOT NULL,
  `penilaian_nyeri_skala` enum('0','1','2','3','4','5','6','7','8','9','10') NOT NULL,
  `penilaian_nyeri_durasi` varchar(50) NOT NULL,
  `kebutuhan_edukasi` varchar(200) DEFAULT NULL,
  `pemeriksaan_lab` varchar(1000) NOT NULL DEFAULT '',
  `skrining_fungsi_skala1` enum('Tak Terkendali/Tak Teratur (Perlu Pencahar)','Kadang-kadang Tak Terkendali (1x Seminggu)','Terkendali Teratur') DEFAULT NULL,
  `skrining_fungsi_nilai1` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala2` enum('Tak Terkendali/Pakai Kateter','Kadang-kadang Tak Terkendali (Hanya 1x/24 Jam )','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai2` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala3` enum('Butuh Pertolongan Orang Lain','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai3` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala4` enum('Tergantung Pertolongan Orang Lain','Perlu Pertolongan Pada Beberapa Kegiatan Tetapi Dapat Mengerjakan Sendiri Beberapa Kegiatan Yang Lain','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai4` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala5` enum('Tidak Mampu','Perlu Ditolong Memotong Makanan','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai5` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala6` enum('Tidak Mampu','Perlu Banyak Bantuan Untuk Bisa Duduk (2 Orang)','Bantuan Minimal 1 Orang','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai6` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala7` enum('Tidak Mampu','Bisa (Pindah) Dengan Kursi Roda','Berjalan Dengan Bantuan 1 Orang','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai7` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala8` enum('Tergantung Orang Lain','Sebagian Dibantu (Misal Mengancing Baju)','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai8` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala9` enum('Tidak Mampu','Butuh Pertolongan','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai9` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_skala10` enum('Tergantung Orang Lain','Mandiri') DEFAULT NULL,
  `skrining_fungsi_nilai10` tinyint(4) DEFAULT NULL,
  `skrining_fungsi_totalnilai` tinyint(4) DEFAULT NULL,
  `hasil_echo` text DEFAULT NULL,
  `rencana` text DEFAULT NULL,
  PRIMARY KEY (`no_rawat`) USING BTREE,
  INDEX `nip`(`nip`) USING BTREE,
  CONSTRAINT `smc_pengkajian_tindakan_invasif_non_bedah_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `reg_periksa` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smc_pengkajian_tindakan_invasif_non_bedah_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `smc_pengkajian_tindakan_invasif_non_bedah_masalah` (
  `no_rawat` varchar(17) NOT NULL,
  `menu` varchar(50) not null,
  `kode_masalah` varchar(3) NOT NULL,
  PRIMARY KEY (`no_rawat`,`menu`,`kode_masalah`) USING BTREE,
  INDEX `menu`(`menu`,`kode_masalah`) USING BTREE,
  CONSTRAINT `smc_pengkajian_tindakan_invasif_non_bedah_masalah_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `smc_pengkajian_tindakan_invasif_non_bedah` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smc_pengkajian_tindakan_invasif_non_bedah_masalah_ibfk_2` FOREIGN KEY (`menu`,`kode_masalah`) REFERENCES `smc_master_masalah_keperawatan` (`menu`,`kode_masalah`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `smc_pengkajian_tindakan_invasif_non_bedah_rencana` (
  `no_rawat` varchar(17) NOT NULL,
  `menu` varchar(50) not null,
  `kode_masalah` varchar(3) NOT NULL,
  `kode_rencana` varchar(3) NOT NULL,
  PRIMARY KEY (`no_rawat`,`menu`,`kode_masalah`,`kode_rencana`) USING BTREE,
  index `menu`(`menu`,`kode_masalah`,`kode_rencana`) USING BTREE,
  CONSTRAINT `smc_pengkajian_tindakan_invasif_non_bedah_rencana_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `smc_pengkajian_tindakan_invasif_non_bedah` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smc_pengkajian_tindakan_invasif_non_bedah_rencana_ibfk_2` FOREIGN KEY (`menu`, `kode_masalah`, `kode_rencana`) REFERENCES `smc_master_rencana_keperawatan` (`menu`, `kode_masalah`, `kode_rencana`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `spesialis` MODIFY COLUMN IF EXISTS `nm_sps` varchar(60) NULL DEFAULT NULL AFTER `kd_sps`;

ALTER TABLE `stts_kerja` ADD COLUMN IF NOT EXISTS `cuti_besar` enum('','Tidak Ada','10 Tahun Dari TMT') NOT NULL DEFAULT '' AFTER `hakcuti`;

ALTER TABLE `stts_kerja` ADD COLUMN IF NOT EXISTS `hakcuti_besar` int NOT NULL DEFAULT 0 AFTER `cuti_besar`;

ALTER TABLE `stts_kerja` ADD COLUMN IF NOT EXISTS `izin` enum('','1 Bulan TMT','3 Bulan TMT','6 Bulan TMT','12 Bulan TMT','1 Bulan per Tahun','3 Bulan per Tahun','6 Bulan per Tahun','12 Bulan per Tahun') NOT NULL DEFAULT '' AFTER `hakcuti_besar`;

ALTER TABLE `stts_kerja` ADD COLUMN IF NOT EXISTS `hakizin` int NOT NULL DEFAULT 0 AFTER `izin`;

ALTER TABLE `stts_kerja` ADD COLUMN IF NOT EXISTS `max_menit` int NOT NULL DEFAULT 0 AFTER `hakizin`;

ALTER TABLE `stts_kerja` ADD COLUMN IF NOT EXISTS `bebas_scanlog` enum('Tidak','Ya') NOT NULL DEFAULT 'Tidak' AFTER `max_menit`;

ALTER TABLE `surat_bebas_tbc` DROP FOREIGN KEY IF EXISTS `surat_bebas_tbc_ibfk_2`;

ALTER TABLE `surat_bebas_tbc` ADD CONSTRAINT `surat_bebas_tbc_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_keterangan_covid` DROP FOREIGN KEY IF EXISTS `surat_keterangan_covid_ibfk_2`;

ALTER TABLE `surat_keterangan_covid` ADD CONSTRAINT `surat_keterangan_covid_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_keterangan_covid` DROP FOREIGN KEY IF EXISTS `surat_keterangan_covid_ibfk_3`;

ALTER TABLE `surat_keterangan_covid` ADD CONSTRAINT `surat_keterangan_covid_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_keterangan_rawat_inap` ADD COLUMN IF NOT EXISTS `kd_dokter` varchar(20) NOT NULL AFTER `tanggalakhir`;

ALTER TABLE `surat_keterangan_rawat_inap` ADD COLUMN IF NOT EXISTS `lamasakit` varchar(20) NULL DEFAULT NULL AFTER `kd_dokter`;

ALTER TABLE `surat_keterangan_rawat_inap` ADD CONSTRAINT `surat_keterangan_rawat_inap_dokter_FK` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE NO ACTION ON UPDATE CASCADE;

ALTER TABLE `surat_keterangan_rawat_inap` ADD INDEX IF NOT EXISTS `surat_keterangan_rawat_inap_dokter_FK`(`kd_dokter`) USING BTREE;

ALTER TABLE `surat_keterangan_sehat` MODIFY COLUMN IF EXISTS `butawarna` enum('Ya','Tidak','-') NOT NULL AFTER `suhu`;

ALTER TABLE `surat_pengajuan_cuti_pasien` DROP FOREIGN KEY IF EXISTS `surat_pengajuan_cuti_pasien_ibfk_2`;

ALTER TABLE `surat_pengajuan_cuti_pasien` ADD CONSTRAINT `surat_pengajuan_cuti_pasien_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_pengajuan_cuti_pasien` DROP FOREIGN KEY IF EXISTS `surat_pengajuan_cuti_pasien_ibfk_3`;

ALTER TABLE `surat_pengajuan_cuti_pasien` ADD CONSTRAINT `surat_pengajuan_cuti_pasien_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_penolakan_anjuran_medis` DROP FOREIGN KEY IF EXISTS `surat_penolakan_anjuran_medis_ibfk_3`;

ALTER TABLE `surat_penolakan_anjuran_medis` ADD CONSTRAINT `surat_penolakan_anjuran_medis_ibfk_3` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_penolakan_resusitasi` DROP FOREIGN KEY IF EXISTS `surat_penolakan_resusitasi_ibfk_2`;

ALTER TABLE `surat_penolakan_resusitasi` ADD CONSTRAINT `surat_penolakan_resusitasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_penolakan_resusitasi` DROP FOREIGN KEY IF EXISTS `surat_penolakan_resusitasi_ibfk_3`;

ALTER TABLE `surat_penolakan_resusitasi` ADD CONSTRAINT `surat_penolakan_resusitasi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_perlindungan_dari_kekerasan` DROP FOREIGN KEY IF EXISTS `surat_perlindungan_dari_kekerasan_ibfk_2`;

ALTER TABLE `surat_perlindungan_dari_kekerasan` ADD CONSTRAINT `surat_perlindungan_dari_kekerasan_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_permintaan_second_opinion` DROP FOREIGN KEY IF EXISTS `surat_permintaan_second_opinion_ibfk_2`;

ALTER TABLE `surat_permintaan_second_opinion` ADD CONSTRAINT `surat_permintaan_second_opinion_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_permintaan_second_opinion` DROP FOREIGN KEY IF EXISTS `surat_permintaan_second_opinion_ibfk_3`;

ALTER TABLE `surat_permintaan_second_opinion` ADD CONSTRAINT `surat_permintaan_second_opinion_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_permohonan_privasi` DROP FOREIGN KEY IF EXISTS `surat_permohonan_privasi_ibfk_2`;

ALTER TABLE `surat_permohonan_privasi` ADD CONSTRAINT `surat_permohonan_privasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_pernyataan_pasien_umum` DROP FOREIGN KEY IF EXISTS `surat_pernyataan_pasien_umum_ibfk_2`;

ALTER TABLE `surat_pernyataan_pasien_umum` ADD CONSTRAINT `surat_pernyataan_pasien_umum_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_persetujuan_pemeriksaan_hiv` DROP FOREIGN KEY IF EXISTS `surat_persetujuan_pemeriksaan_hiv_ibfk_2`;

ALTER TABLE `surat_persetujuan_pemeriksaan_hiv` ADD CONSTRAINT `surat_persetujuan_pemeriksaan_hiv_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nik`) REFERENCES `pegawai` (`nik`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_persetujuan_rawat_inap` DROP FOREIGN KEY IF EXISTS `surat_persetujuan_rawat_inap_ibfk_2`;

ALTER TABLE `surat_persetujuan_rawat_inap` ADD CONSTRAINT `surat_persetujuan_rawat_inap_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_persetujuan_umum` DROP FOREIGN KEY IF EXISTS `surat_persetujuan_umum_ibfk_2`;

ALTER TABLE `surat_persetujuan_umum` ADD CONSTRAINT `surat_persetujuan_umum_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_pulang_atas_permintaan_sendiri` DROP FOREIGN KEY IF EXISTS `surat_pulang_atas_permintaan_sendiri_ibfk_2`;

ALTER TABLE `surat_pulang_atas_permintaan_sendiri` ADD CONSTRAINT `surat_pulang_atas_permintaan_sendiri_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_serah_terima_barang_anggota_tubuh` DROP FOREIGN KEY IF EXISTS `surat_serah_terima_barang_anggota_tubuh_ibfk_2`;

ALTER TABLE `surat_serah_terima_barang_anggota_tubuh` ADD CONSTRAINT `surat_serah_terima_barang_anggota_tubuh_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `surat_skbn` DROP FOREIGN KEY IF EXISTS `surat_skbn_ibfk_2`;

ALTER TABLE `surat_skbn` ADD CONSTRAINT `surat_skbn_ibfk_2` FOREIGN KEY IF NOT EXISTS (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `suratsakitpihak2` MODIFY COLUMN IF EXISTS `hubungan` enum('Suami','Istri','Anak','Ayah','Ibu','Saudara','Keponakan') NOT NULL AFTER `alamat`;

ALTER TABLE `suratsakitpihak2` ADD PRIMARY KEY IF NOT EXISTS (`no_surat`) USING BTREE;

ALTER TABLE `tamppiutang` DROP INDEX IF EXISTS `PRIMARY`;

ALTER TABLE `tamppiutang` ADD PRIMARY KEY IF NOT EXISTS (`petugas`, `kode_brng`, `no_batch`, `no_faktur`);

ALTER TABLE `tamppiutang` ADD COLUMN IF NOT EXISTS `no_racik` varchar(2) NULL DEFAULT NULL AFTER `aturan_pakai`;

CREATE TABLE IF NOT EXISTS `tampjurnal_rvpbpjs`  (
  `kd_rek` char(15) NOT NULL,
  `nm_rek` varchar(100) NULL DEFAULT NULL,
  `debet` double NOT NULL,
  `kredit` double NOT NULL,
  PRIMARY KEY (`kd_rek`) USING HASH,
  INDEX `nm_rek`(`nm_rek`) USING HASH,
  INDEX `debet`(`debet`) USING HASH,
  INDEX `kredit`(`kredit`) USING HASH
) ENGINE = MEMORY CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Fixed;

CREATE TABLE IF NOT EXISTS `tampjurnal_smc`  (
  `kd_rek` char(15) NOT NULL,
  `nm_rek` varchar(100) NULL DEFAULT NULL,
  `debet` double NOT NULL,
  `kredit` double NOT NULL,
  `user_id` varchar(20) NOT NULL,
  `ip` varchar(25) NOT NULL,
  PRIMARY KEY (`kd_rek`, `user_id`, `ip`) USING HASH
) ENGINE = MEMORY CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Fixed;

ALTER TABLE `telaah_farmasi` DROP FOREIGN KEY IF EXISTS `telaah_farmasi_ibfk_2`;

ALTER TABLE `telaah_farmasi` ADD CONSTRAINT `telaah_farmasi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS `tempinacbg`  (
  `no_sep` varchar(40) NOT NULL,
  `cmg_code` varchar(10) NOT NULL,
  `cmg_description` varchar(100) NULL DEFAULT NULL,
  `cmg_type` varchar(50) NULL DEFAULT NULL,
  PRIMARY KEY (`no_sep`, `cmg_code`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `template_laboratorium` MODIFY COLUMN IF EXISTS `method` varchar(30) NOT NULL DEFAULT '' AFTER `nilai_rujukan_pa`;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc`  (
  `no_template` varchar(20) NOT NULL,
  `keterangan` varchar(50) NOT NULL,
  `kd_pj` char(3) NOT NULL,
  `tambahan_rp` double NOT NULL DEFAULT 0,
  `diskon_rp` double NOT NULL DEFAULT 0,
  `total_rp` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_template`) USING BTREE,
  INDEX `kd_pj` (`kd_pj`) USING BTREE,
  INDEX `keterangan` (`keterangan`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_ibfk_1` FOREIGN KEY (`kd_pj`) REFERENCES `penjab` (`kd_pj`) ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc_detail_permintaan_lab`  (
  `no_template` varchar(20) NOT NULL,
  `kd_jenis_prw` varchar(15) NOT NULL,
  `id_template` int(11) NOT NULL,
  PRIMARY KEY (`no_template`,`kd_jenis_prw`,`id_template`) USING BTREE,
  INDEX `kd_jenis_prw` (`kd_jenis_prw`) USING BTREE,
  INDEX `id_template` (`id_template`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_detail_permintaan_lab_ibfk_1` FOREIGN KEY (`no_template`) REFERENCES `template_paket_mcu_smc` (`no_template`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_detail_permintaan_lab_ibfk_2` FOREIGN KEY (`kd_jenis_prw`) REFERENCES `jns_perawatan_lab` (`kd_jenis_prw`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_detail_permintaan_lab_ibfk_3` FOREIGN KEY (`id_template`) REFERENCES `template_laboratorium` (`id_template`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc_pengurangan_biaya`  (
  `no_template` varchar(20) NOT NULL,
  `nama_pengurangan` varchar(60) NOT NULL,
  `besar_pengurangan` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_template`,`nama_pengurangan`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_pengurangan_biaya_ibfk_1` FOREIGN KEY (`no_template`) REFERENCES `template_paket_mcu_smc` (`no_template`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc_permintaan_lab`  (
  `no_template` varchar(20) NOT NULL,
  `kd_jenis_prw` varchar(15) NOT NULL,
  PRIMARY KEY (`no_template`,`kd_jenis_prw`) USING BTREE,
  INDEX `kd_jenis_prw` (`kd_jenis_prw`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_permintaan_lab_ibfk_1` FOREIGN KEY (`no_template`) REFERENCES `template_paket_mcu_smc` (`no_template`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_permintaan_lab_ibfk_2` FOREIGN KEY (`kd_jenis_prw`) REFERENCES `jns_perawatan_lab` (`kd_jenis_prw`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc_permintaan_radiologi`  (
  `no_template` varchar(20) NOT NULL,
  `kd_jenis_prw` varchar(15) NOT NULL,
  PRIMARY KEY (`no_template`,`kd_jenis_prw`) USING BTREE,
  INDEX `kd_jenis_prw` (`kd_jenis_prw`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_permintaan_radiologi_ibfk_1` FOREIGN KEY (`no_template`) REFERENCES `template_paket_mcu_smc` (`no_template`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_permintaan_radiologi_ibfk_2` FOREIGN KEY (`kd_jenis_prw`) REFERENCES `jns_perawatan_radiologi` (`kd_jenis_prw`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc_tambahan_biaya`  (
  `no_template` varchar(20) NOT NULL,
  `nama_biaya` varchar(60) NOT NULL,
  `besar_biaya` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`no_template`,`nama_biaya`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_tambahan_biaya_ibfk_1` FOREIGN KEY (`no_template`) REFERENCES `template_paket_mcu_smc` (`no_template`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc_tindakan_dr`  (
  `no_template` varchar(20) NOT NULL,
  `kd_jenis_prw` varchar(15) NOT NULL,
  `kd_dokter` varchar(20) NULL DEFAULT NULL,
  PRIMARY KEY (`no_template`,`kd_jenis_prw`) USING BTREE,
  INDEX `kd_jenis_prw` (`kd_jenis_prw`) USING BTREE,
  INDEX `kd_dokter` (`kd_dokter`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_tindakan_dr_ibfk_1` FOREIGN KEY (`no_template`) REFERENCES `template_paket_mcu_smc` (`no_template`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_tindakan_dr_ibfk_2` FOREIGN KEY (`kd_jenis_prw`) REFERENCES `jns_perawatan` (`kd_jenis_prw`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_tindakan_dr_ibfk_3` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc_tindakan_drpr`  (
  `no_template` varchar(20) NOT NULL,
  `kd_jenis_prw` varchar(15) NOT NULL,
  `kd_dokter` varchar(20) NULL DEFAULT NULL,
  PRIMARY KEY (`no_template`,`kd_jenis_prw`) USING BTREE,
  INDEX `kd_jenis_prw` (`kd_jenis_prw`) USING BTREE,
  INDEX `kd_dokter` (`kd_dokter`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_tindakan_drpr_ibfk_1` FOREIGN KEY (`no_template`) REFERENCES `template_paket_mcu_smc` (`no_template`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_tindakan_drpr_ibfk_2` FOREIGN KEY (`kd_jenis_prw`) REFERENCES `jns_perawatan` (`kd_jenis_prw`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_tindakan_drpr_ibfk_3` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `template_paket_mcu_smc_tindakan_pr`  (
  `no_template` varchar(20) NOT NULL,
  `kd_jenis_prw` varchar(15) NOT NULL,
  PRIMARY KEY (`no_template`,`kd_jenis_prw`) USING BTREE,
  INDEX `kd_jenis_prw` (`kd_jenis_prw`) USING BTREE,
  CONSTRAINT `template_paket_mcu_smc_tindakan_pr_ibfk_1` FOREIGN KEY (`no_template`) REFERENCES `template_paket_mcu_smc` (`no_template`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `template_paket_mcu_smc_tindakan_pr_ibfk_2` FOREIGN KEY (`kd_jenis_prw`) REFERENCES `jns_perawatan` (`kd_jenis_prw`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

CREATE TABLE IF NOT EXISTS `template_umum_smc`  (
  `no_template` varchar(5) NOT NULL,
  `menu` varchar(50) NOT NULL,
  `field` varchar(50) NOT NULL,
  `kd_dokter` varchar(20) NULL DEFAULT NULL,
  `nama_template` varchar(100) NOT NULL,
  `isi_template` text NOT NULL,
  PRIMARY KEY (`no_template`,`menu`,`field`) USING BTREE,
  INDEX `menu`(`menu`,`field`) USING BTREE,
  INDEX `kd_dokter`(`kd_dokter`) USING BTREE,
  CONSTRAINT `template_umum_smc_ibfk_1` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `temporary` DROP INDEX IF EXISTS `no`;

ALTER TABLE `temporary_bayar_ralan` DROP INDEX IF EXISTS `no`;

ALTER TABLE `temporary_bayar_ranap` DROP INDEX IF EXISTS `no`;

CREATE TABLE IF NOT EXISTS `temporary_besar`  (
  `userid` varchar(30) NOT NULL,
  `ipaddress` varchar(30) NOT NULL,
  `no` int(10) UNSIGNED NULL DEFAULT 1,
  `temp1` varchar(500) NULL DEFAULT NULL,
  `temp2` varchar(500) NULL DEFAULT NULL,
  `temp3` varchar(500) NULL DEFAULT NULL,
  `temp4` varchar(500) NULL DEFAULT NULL,
  `temp5` varchar(500) NULL DEFAULT NULL,
  `temp6` varchar(500) NULL DEFAULT NULL,
  `temp7` varchar(500) NULL DEFAULT NULL,
  `temp8` varchar(500) NULL DEFAULT NULL,
  `temp9` varchar(500) NULL DEFAULT NULL,
  `temp10` varchar(500) NULL DEFAULT NULL,
  `temp11` varchar(500) NULL DEFAULT NULL,
  `temp12` varchar(500) NULL DEFAULT NULL,
  `temp13` varchar(500) NULL DEFAULT NULL,
  `temp14` varchar(500) NULL DEFAULT NULL,
  `temp15` varchar(500) NULL DEFAULT NULL,
  `temp16` varchar(500) NULL DEFAULT NULL,
  `temp17` varchar(500) NULL DEFAULT NULL,
  `temp18` varchar(500) NULL DEFAULT NULL,
  `temp19` varchar(500) NULL DEFAULT NULL,
  `temp20` varchar(500) NULL DEFAULT NULL,
  `temp21` varchar(500) NULL DEFAULT NULL,
  `temp22` varchar(500) NULL DEFAULT NULL,
  `temp23` varchar(500) NULL DEFAULT NULL,
  `temp24` varchar(500) NULL DEFAULT NULL,
  `temp25` varchar(500) NULL DEFAULT NULL,
  `temp26` varchar(500) NULL DEFAULT NULL,
  `temp27` varchar(500) NULL DEFAULT NULL,
  `temp28` varchar(500) NULL DEFAULT NULL,
  `temp29` varchar(500) NULL DEFAULT NULL,
  `temp30` varchar(500) NULL DEFAULT NULL,
  `temp31` varchar(500) NULL DEFAULT NULL,
  `temp32` varchar(500) NULL DEFAULT NULL,
  `temp33` varchar(500) NULL DEFAULT NULL,
  `temp34` varchar(500) NULL DEFAULT NULL,
  `temp35` varchar(500) NULL DEFAULT NULL,
  `temp36` varchar(500) NULL DEFAULT NULL,
  `temp37` varchar(500) NULL DEFAULT NULL,
  `temp38` varchar(500) NULL DEFAULT NULL,
  `temp39` varchar(500) NULL DEFAULT NULL,
  `temp40` varchar(500) NULL DEFAULT NULL,
  `temp41` varchar(500) NULL DEFAULT NULL,
  `temp42` varchar(500) NULL DEFAULT NULL,
  `temp43` varchar(500) NULL DEFAULT NULL,
  `temp44` varchar(500) NULL DEFAULT NULL,
  `temp45` varchar(500) NULL DEFAULT NULL,
  `temp46` varchar(500) NULL DEFAULT NULL,
  `temp47` varchar(500) NULL DEFAULT NULL,
  `temp48` varchar(500) NULL DEFAULT NULL,
  `temp49` varchar(500) NULL DEFAULT NULL,
  `temp50` varchar(500) NULL DEFAULT NULL,
  `temp51` varchar(500) NULL DEFAULT NULL,
  `temp52` varchar(500) NULL DEFAULT NULL,
  `temp53` varchar(500) NULL DEFAULT NULL,
  `temp54` varchar(500) NULL DEFAULT NULL,
  `temp55` varchar(500) NULL DEFAULT NULL,
  `temp56` varchar(500) NULL DEFAULT NULL,
  `temp57` varchar(500) NULL DEFAULT NULL,
  `temp58` varchar(500) NULL DEFAULT NULL,
  `temp59` varchar(500) NULL DEFAULT NULL,
  `temp60` varchar(500) NULL DEFAULT NULL,
  `temp61` varchar(500) NULL DEFAULT NULL,
  `temp62` varchar(500) NULL DEFAULT NULL,
  `temp63` varchar(500) NULL DEFAULT NULL,
  `temp64` varchar(500) NULL DEFAULT NULL,
  `temp65` varchar(500) NULL DEFAULT NULL,
  `temp66` varchar(500) NULL DEFAULT NULL,
  `temp67` varchar(500) NULL DEFAULT NULL,
  `temp68` varchar(500) NULL DEFAULT NULL,
  `temp69` varchar(500) NULL DEFAULT NULL,
  `temp70` varchar(500) NULL DEFAULT NULL,
  `temp71` varchar(500) NULL DEFAULT NULL,
  `temp72` varchar(500) NULL DEFAULT NULL,
  `temp73` varchar(500) NULL DEFAULT NULL,
  `temp74` varchar(500) NULL DEFAULT NULL,
  `temp75` varchar(500) NULL DEFAULT NULL,
  `temp76` varchar(500) NULL DEFAULT NULL,
  `temp77` varchar(500) NULL DEFAULT NULL,
  `temp78` varchar(500) NULL DEFAULT NULL,
  `temp79` varchar(500) NULL DEFAULT NULL,
  INDEX `userid`(`userid`) USING BTREE,
  INDEX `ipaddress`(`ipaddress`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `temporary_lab` DROP INDEX IF EXISTS `no`;

ALTER TABLE `temporary_permintaan_lab` DROP INDEX IF EXISTS `no`;

ALTER TABLE `temporary_permintaan_labmb` DROP INDEX IF EXISTS `no`;

ALTER TABLE `temporary_presensi` MODIFY COLUMN IF EXISTS `shift` enum('Pagi', 'Pagi2', 'Pagi3', 'Pagi4', 'Pagi5', 'Pagi6', 'Pagi7', 'Pagi8', 'Pagi9', 'Pagi10', 'Siang', 'Siang2', 'Siang3', 'Siang4', 'Siang5', 'Siang6', 'Siang7', 'Siang8', 'Siang9', 'Siang10', 'Malam', 'Malam2', 'Malam3', 'Malam4', 'Malam5', 'Malam6', 'Malam7', 'Malam8', 'Malam9', 'Malam10', 'Midle Pagi1', 'Midle Pagi2', 'Midle Pagi3', 'Midle Pagi4', 'Midle Pagi5', 'Midle Pagi6', 'Midle Pagi7', 'Midle Pagi8', 'Midle Pagi9', 'Midle Pagi10', 'Midle Siang1', 'Midle Siang2', 'Midle Siang3', 'Midle Siang4', 'Midle Siang5', 'Midle Siang6', 'Midle Siang7', 'Midle Siang8', 'Midle Siang9', 'Midle Siang10', 'Midle Malam1', 'Midle Malam2', 'Midle Malam3', 'Midle Malam4', 'Midle Malam5', 'Midle Malam6', 'Midle Malam7', 'Midle Malam8', 'Midle Malam9', 'Midle Malam10', 'Pagi11', 'Pagi12', 'Pagi13', 'Pagi14', 'Pagi15', 'Pagi16', 'Pagi17', 'Pagi18', 'Pagi19', 'Pagi20', 'Pagi21', 'Pagi22', 'Pagi23', 'Pagi24', 'Pagi25', 'Pagi26', 'Pagi27', 'Pagi28', 'Pagi29', 'Pagi30', 'Pagi31', 'Pagi32', 'Pagi33', 'Pagi34', 'Pagi35', 'Pagi36', 'Pagi37', 'Pagi38', 'Pagi39', 'Pagi40', 'Siang11', 'Siang12', 'Siang13', 'Siang14', 'Siang15', 'Siang16', 'Siang17', 'Siang18', 'Siang19', 'Siang20', 'Siang21', 'Siang22', 'Siang23', 'Siang24', 'Siang25', 'Siang26', 'Siang27', 'Siang28', 'Siang29', 'Siang30', 'Siang31', 'Siang32', 'Siang33', 'Siang34', 'Siang35', 'Siang36', 'Siang37', 'Siang38', 'Siang39', 'Siang40', 'Malam11', 'Malam12', 'Malam13', 'Malam14', 'Malam15', 'Malam16', 'Malam17', 'Malam18', 'Malam19', 'Malam20', 'Malam21', 'Malam22', 'Malam23', 'Malam24', 'Malam25', 'Malam26', 'Malam27', 'Malam28', 'Malam29', 'Malam30', 'Malam31', 'Malam32', 'Malam33', 'Malam34', 'Malam35', 'Malam36', 'Malam37', 'Malam38', 'Malam39', 'Malam40', 'Midle Pagi11', 'Midle Pagi12', 'Midle Pagi13', 'Midle Pagi14', 'Midle Pagi15', 'Midle Pagi16', 'Midle Pagi17', 'Midle Pagi18', 'Midle Pagi19', 'Midle Pagi20', 'Midle Pagi21', 'Midle Pagi22', 'Midle Pagi23', 'Midle Pagi24', 'Midle Pagi25', 'Midle Pagi26', 'Midle Pagi27', 'Midle Pagi28', 'Midle Pagi29', 'Midle Pagi30', 'Midle Pagi31', 'Midle Pagi32', 'Midle Pagi33', 'Midle Pagi34', 'Midle Pagi35', 'Midle Pagi36', 'Midle Pagi37', 'Midle Pagi38', 'Midle Pagi39', 'Midle Pagi40', 'Midle Siang11', 'Midle Siang12', 'Midle Siang13', 'Midle Siang14', 'Midle Siang15', 'Midle Siang16', 'Midle Siang17', 'Midle Siang18', 'Midle Siang19', 'Midle Siang20', 'Midle Siang21', 'Midle Siang22', 'Midle Siang23', 'Midle Siang24', 'Midle Siang25', 'Midle Siang26', 'Midle Siang27', 'Midle Siang28', 'Midle Siang29', 'Midle Siang30', 'Midle Siang31', 'Midle Siang32', 'Midle Siang33', 'Midle Siang34', 'Midle Siang35', 'Midle Siang36', 'Midle Siang37', 'Midle Siang38', 'Midle Siang39', 'Midle Siang40', 'Midle Malam11', 'Midle Malam12', 'Midle Malam13', 'Midle Malam14', 'Midle Malam15', 'Midle Malam16', 'Midle Malam17', 'Midle Malam18', 'Midle Malam19', 'Midle Malam20', 'Midle Malam21', 'Midle Malam22', 'Midle Malam23', 'Midle Malam24', 'Midle Malam25', 'Midle Malam26', 'Midle Malam27', 'Midle Malam28', 'Midle Malam29', 'Midle Malam30', 'Midle Malam31', 'Midle Malam32', 'Midle Malam33', 'Midle Malam34', 'Midle Malam35', 'Midle Malam36', 'Midle Malam37', 'Midle Malam38', 'Midle Malam39', 'Midle Malam40') NOT NULL;

ALTER TABLE `temporary_radiologi` DROP INDEX IF EXISTS `no`;

ALTER TABLE `temporary_resep` DROP INDEX IF EXISTS `no`;

ALTER TABLE `temporary2` DROP INDEX IF EXISTS `no`;

ALTER TABLE `timeout_sebelum_insisi` DROP FOREIGN KEY IF EXISTS `timeout_sebelum_insisi_ibfk_2`;

ALTER TABLE `timeout_sebelum_insisi` ADD CONSTRAINT `timeout_sebelum_insisi_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip_perawat_ok`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `timeout_sebelum_insisi` DROP FOREIGN KEY IF EXISTS `timeout_sebelum_insisi_ibfk_3`;

ALTER TABLE `timeout_sebelum_insisi` ADD CONSTRAINT `timeout_sebelum_insisi_ibfk_3` FOREIGN KEY IF NOT EXISTS (`kd_dokter_anestesi`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `timeout_sebelum_insisi` DROP FOREIGN KEY IF EXISTS `timeout_sebelum_insisi_ibfk_4`;

ALTER TABLE `timeout_sebelum_insisi` ADD CONSTRAINT `timeout_sebelum_insisi_ibfk_4` FOREIGN KEY IF NOT EXISTS (`kd_dokter_bedah`) REFERENCES `dokter` (`kd_dokter`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `timeout_sebelum_insisi`
  MODIFY COLUMN IF EXISTS `id_observation_sncn` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_bedah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_dokter_anestesi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_verbal_identitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_verbal_tindakan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_verbal_area_insisi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penandaan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_lama_operasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_radiologi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ctscan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_mri` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_antibiotik` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kehilangan_darah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hal_khusus` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_sterilitas` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_verifikasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `trackersql` ADD INDEX IF NOT EXISTS `trackersql_tanggal_IDX`(`tanggal`) USING BTREE;

ALTER TABLE `transfer_pasien_antar_ruang`
  MODIFY COLUMN IF EXISTS `id_observation_ruang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_indikasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_metode` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_peralatan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_prosedur` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_obat` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_penunjang` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_persetujuan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas_menyerahkan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_petugas_menerima` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_sebelum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ku_sebelum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td_sebelum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi_sebelum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr_sebelum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu_sebelum` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_keluhan_sesudah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_ku_sesudah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_td_sesudah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_nadi_sesudah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_rr_sesudah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_suhu_sesudah` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_utama` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosa_sekunder` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `uji_fungsi_kfr`
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis_fungsional` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_condition_diagnosis_medis` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_hasil` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_observation_kesimpulan` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_careplan_rekomendasi` varchar(40) NULL DEFAULT '' INVISIBLE,
  MODIFY COLUMN IF EXISTS `id_composition` varchar(40) NULL DEFAULT '' INVISIBLE;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `edit_hapus_spo_medis` enum('true','false') NULL DEFAULT NULL AFTER `penatalaksanaan_terapi_okupasi`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `edit_hapus_spo_nonmedis` enum('true','false') NULL DEFAULT NULL AFTER `edit_hapus_spo_medis`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `bpjs_kompilasi_berkas_klaim` enum('true','false') NULL DEFAULT NULL AFTER `satu_sehat_kirim_specimen_radiologi`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `pindah_kamar_pilihan_2` enum('true','false') NULL DEFAULT NULL AFTER `ringkasan_hutang_vendor_dapur`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `set_pintu_poli` enum('true','false') NULL DEFAULT NULL AFTER `validasi_pengujian_sampel_lab_kesehatan_lingkungan`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `bpjs_kirim_obat_smc` enum('true','false') NULL DEFAULT NULL AFTER `parameter_pengujian_lab_kesehatan_lingkungan`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `bpjs_edit_kirim_obat_smc` enum('true','false') NULL DEFAULT NULL AFTER `bpjs_kirim_obat_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `bpjs_riwayat_obat_smc` enum('true','false') NULL DEFAULT NULL AFTER `bpjs_edit_kirim_obat_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `bpjs_riwayat_pelayanan_resep_smc` enum('true','false') NULL DEFAULT NULL AFTER `bpjs_riwayat_obat_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `pintu_poli` enum('true','false') NULL DEFAULT NULL AFTER `bpjs_potensi_prb`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `bpjs_riwayat_surat_smc` enum('true','false') NULL DEFAULT NULL AFTER `bpjs_rekap_peserta_prb_apotek`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `pengkajian_tindakan_invasif_non_bedah_smc` enum('true','false') DEFAULT NULL AFTER `catatan_observasi_ruang_ok`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `pengajuan_izin_smc` enum('true','false') DEFAULT NULL AFTER `pengkajian_tindakan_invasif_non_bedah_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `jam_masuk_smc` enum('true','false') NULL DEFAULT NULL AFTER `pengajuan_izin_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `jadwal_pegawai_smc` enum('true','false') NULL DEFAULT NULL AFTER `jam_masuk_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `template_laboratorium_smc` enum('true','false') NULL DEFAULT NULL AFTER `ringkasan_beban_hutang_lain`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `rekap_kehadiran_smc` enum('true','false') NULL DEFAULT NULL AFTER `template_laboratorium_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `ipsrs_stok_akhir_pertanggal_smc` enum('true','false') NULL DEFAULT NULL AFTER `rekap_kehadiran_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `template_paket_mcu_smc` enum('true','false') NULL DEFAULT NULL AFTER `ipsrs_stok_akhir_pertanggal_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `master_template_paket_mcu_smc` enum('true','false') NULL DEFAULT NULL AFTER `template_paket_mcu_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `hapus_permintaan_lab_smc` enum('true','false') NULL DEFAULT NULL AFTER `master_template_paket_mcu_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `hapus_permintaan_radiologi_smc` enum('true','false') NULL DEFAULT NULL AFTER `hapus_permintaan_lab_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `template_umum_smc` enum('true','false') NULL DEFAULT NULL AFTER `hapus_permintaan_radiologi_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `satu_sehat_mapping_diet_smc` enum('true','false') NULL DEFAULT NULL AFTER `template_umum_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `satu_sehat_kirim_nutritionorder_smc` enum('true','false') NULL DEFAULT NULL AFTER `satu_sehat_mapping_diet_smc`;

ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `hapus_penagihan_piutang_smc` enum('true','false') NULL DEFAULT NULL AFTER `satu_sehat_kirim_nutritionorder_smc`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `penyakit` enum('true','false') NULL DEFAULT NULL AFTER `password`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `obat_penyakit` enum('true','false') NULL DEFAULT NULL AFTER `penyakit`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `dokter` enum('true','false') NULL DEFAULT NULL AFTER `obat_penyakit`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `jadwal_praktek` enum('true','false') NULL DEFAULT NULL AFTER `dokter`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `petugas` enum('true','false') NULL DEFAULT NULL AFTER `jadwal_praktek`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pasien` enum('true','false') NULL DEFAULT NULL AFTER `petugas`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `registrasi` enum('true','false') NULL DEFAULT NULL AFTER `pasien`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tindakan_ralan` enum('true','false') NULL DEFAULT NULL AFTER `registrasi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `kamar_inap` enum('true','false') NULL DEFAULT NULL AFTER `tindakan_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tindakan_ranap` enum('true','false') NULL DEFAULT NULL AFTER `kamar_inap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `operasi` enum('true','false') NULL DEFAULT NULL AFTER `tindakan_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rujukan_keluar` enum('true','false') NULL DEFAULT NULL AFTER `operasi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rujukan_masuk` enum('true','false') NULL DEFAULT NULL AFTER `rujukan_keluar`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `beri_obat` enum('true','false') NULL DEFAULT NULL AFTER `rujukan_masuk`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `resep_pulang` enum('true','false') NULL DEFAULT NULL AFTER `beri_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pasien_meninggal` enum('true','false') NULL DEFAULT NULL AFTER `resep_pulang`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `diet_pasien` enum('true','false') NULL DEFAULT NULL AFTER `pasien_meninggal`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `kelahiran_bayi` enum('true','false') NULL DEFAULT NULL AFTER `diet_pasien`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `periksa_lab` enum('true','false') NULL DEFAULT NULL AFTER `kelahiran_bayi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `periksa_radiologi` enum('true','false') NULL DEFAULT NULL AFTER `periksa_lab`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `kasir_ralan` enum('true','false') NULL DEFAULT NULL AFTER `periksa_radiologi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `deposit_pasien` enum('true','false') NULL DEFAULT NULL AFTER `kasir_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `piutang_pasien` enum('true','false') NULL DEFAULT NULL AFTER `deposit_pasien`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `peminjaman_berkas` enum('true','false') NULL DEFAULT NULL AFTER `piutang_pasien`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `barcode` enum('true','false') NULL DEFAULT NULL AFTER `peminjaman_berkas`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `presensi_harian` enum('true','false') NULL DEFAULT NULL AFTER `barcode`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `presensi_bulanan` enum('true','false') NULL DEFAULT NULL AFTER `presensi_harian`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pegawai_admin` enum('true','false') NULL DEFAULT NULL AFTER `presensi_bulanan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pegawai_user` enum('true','false') NULL DEFAULT NULL AFTER `pegawai_admin`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `suplier` enum('true','false') NULL DEFAULT NULL AFTER `pegawai_user`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `satuan_barang` enum('true','false') NULL DEFAULT NULL AFTER `suplier`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `konversi_satuan` enum('true','false') NULL DEFAULT NULL AFTER `satuan_barang`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `jenis_barang` enum('true','false') NULL DEFAULT NULL AFTER `konversi_satuan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `obat` enum('true','false') NULL DEFAULT NULL AFTER `jenis_barang`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `stok_opname_obat` enum('true','false') NULL DEFAULT NULL AFTER `obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `stok_obat_pasien` enum('true','false') NULL DEFAULT NULL AFTER `stok_opname_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pengadaan_obat` enum('true','false') NULL DEFAULT NULL AFTER `stok_obat_pasien`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pemesanan_obat` enum('true','false') NULL DEFAULT NULL AFTER `pengadaan_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `penjualan_obat` enum('true','false') NULL DEFAULT NULL AFTER `pemesanan_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `piutang_obat` enum('true','false') NULL DEFAULT NULL AFTER `penjualan_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `retur_ke_suplier` enum('true','false') NULL DEFAULT NULL AFTER `piutang_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `retur_dari_pembeli` enum('true','false') NULL DEFAULT NULL AFTER `retur_ke_suplier`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `retur_obat_ranap` enum('true','false') NULL DEFAULT NULL AFTER `retur_dari_pembeli`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `retur_piutang_pasien` enum('true','false') NULL DEFAULT NULL AFTER `retur_obat_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `keuntungan_penjualan` enum('true','false') NULL DEFAULT NULL AFTER `retur_piutang_pasien`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `keuntungan_beri_obat` enum('true','false') NULL DEFAULT NULL AFTER `keuntungan_penjualan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `sirkulasi_obat` enum('true','false') NULL DEFAULT NULL AFTER `keuntungan_beri_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `ipsrs_barang` enum('true','false') NULL DEFAULT NULL AFTER `sirkulasi_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `ipsrs_pengadaan_barang` enum('true','false') NULL DEFAULT NULL AFTER `ipsrs_barang`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `ipsrs_stok_keluar` enum('true','false') NULL DEFAULT NULL AFTER `ipsrs_pengadaan_barang`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `ipsrs_rekap_pengadaan` enum('true','false') NULL DEFAULT NULL AFTER `ipsrs_stok_keluar`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `ipsrs_rekap_stok_keluar` enum('true','false') NULL DEFAULT NULL AFTER `ipsrs_rekap_pengadaan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `ipsrs_pengeluaran_harian` enum('true','false') NULL DEFAULT NULL AFTER `ipsrs_rekap_stok_keluar`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `inventaris_jenis` enum('true','false') NULL DEFAULT NULL AFTER `ipsrs_pengeluaran_harian`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `inventaris_kategori` enum('true','false') NULL DEFAULT NULL AFTER `inventaris_jenis`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `inventaris_merk` enum('true','false') NULL DEFAULT NULL AFTER `inventaris_kategori`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `inventaris_ruang` enum('true','false') NULL DEFAULT NULL AFTER `inventaris_merk`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `inventaris_produsen` enum('true','false') NULL DEFAULT NULL AFTER `inventaris_ruang`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `inventaris_koleksi` enum('true','false') NULL DEFAULT NULL AFTER `inventaris_produsen`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `inventaris_inventaris` enum('true','false') NULL DEFAULT NULL AFTER `inventaris_koleksi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `inventaris_sirkulasi` enum('true','false') NULL DEFAULT NULL AFTER `inventaris_inventaris`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `parkir_jenis` enum('true','false') NULL DEFAULT NULL AFTER `inventaris_sirkulasi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `parkir_in` enum('true','false') NULL DEFAULT NULL AFTER `parkir_jenis`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `parkir_out` enum('true','false') NULL DEFAULT NULL AFTER `parkir_in`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `parkir_rekap_harian` enum('true','false') NULL DEFAULT NULL AFTER `parkir_out`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `parkir_rekap_bulanan` enum('true','false') NULL DEFAULT NULL AFTER `parkir_rekap_harian`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `informasi_kamar` enum('true','false') NULL DEFAULT NULL AFTER `parkir_rekap_bulanan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `harian_tindakan_poli` enum('true','false') NULL DEFAULT NULL AFTER `informasi_kamar`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `obat_per_poli` enum('true','false') NULL DEFAULT NULL AFTER `harian_tindakan_poli`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `obat_per_kamar` enum('true','false') NULL DEFAULT NULL AFTER `obat_per_poli`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `obat_per_dokter_ralan` enum('true','false') NULL DEFAULT NULL AFTER `obat_per_kamar`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `obat_per_dokter_ranap` enum('true','false') NULL DEFAULT NULL AFTER `obat_per_dokter_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `harian_dokter` enum('true','false') NULL DEFAULT NULL AFTER `obat_per_dokter_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `bulanan_dokter` enum('true','false') NULL DEFAULT NULL AFTER `harian_dokter`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `harian_paramedis` enum('true','false') NULL DEFAULT NULL AFTER `bulanan_dokter`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `bulanan_paramedis` enum('true','false') NULL DEFAULT NULL AFTER `harian_paramedis`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pembayaran_ralan` enum('true','false') NULL DEFAULT NULL AFTER `bulanan_paramedis`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pembayaran_ranap` enum('true','false') NULL DEFAULT NULL AFTER `pembayaran_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rekap_pembayaran_ralan` enum('true','false') NULL DEFAULT NULL AFTER `pembayaran_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rekap_pembayaran_ranap` enum('true','false') NULL DEFAULT NULL AFTER `rekap_pembayaran_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tagihan_masuk` enum('true','false') NULL DEFAULT NULL AFTER `rekap_pembayaran_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tambahan_biaya` enum('true','false') NULL DEFAULT NULL AFTER `tagihan_masuk`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `potongan_biaya` enum('true','false') NULL DEFAULT NULL AFTER `tambahan_biaya`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `resep_obat` enum('true','false') NULL DEFAULT NULL AFTER `potongan_biaya`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `resume_pasien` enum('true','false') NULL DEFAULT NULL AFTER `resep_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `penyakit_ralan` enum('true','false') NULL DEFAULT NULL AFTER `resume_pasien`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `penyakit_ranap` enum('true','false') NULL DEFAULT NULL AFTER `penyakit_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `kamar` enum('true','false') NULL DEFAULT NULL AFTER `penyakit_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tarif_ralan` enum('true','false') NULL DEFAULT NULL AFTER `kamar`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tarif_ranap` enum('true','false') NULL DEFAULT NULL AFTER `tarif_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tarif_lab` enum('true','false') NULL DEFAULT NULL AFTER `tarif_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tarif_radiologi` enum('true','false') NULL DEFAULT NULL AFTER `tarif_lab`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tarif_operasi` enum('true','false') NULL DEFAULT NULL AFTER `tarif_radiologi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `akun_rekening` enum('true','false') NULL DEFAULT NULL AFTER `tarif_operasi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rekening_tahun` enum('true','false') NULL DEFAULT NULL AFTER `akun_rekening`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `posting_jurnal` enum('true','false') NULL DEFAULT NULL AFTER `rekening_tahun`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `buku_besar` enum('true','false') NULL DEFAULT NULL AFTER `posting_jurnal`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `cashflow` enum('true','false') NULL DEFAULT NULL AFTER `buku_besar`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `keuangan` enum('true','false') NULL DEFAULT NULL AFTER `cashflow`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pengeluaran` enum('true','false') NULL DEFAULT NULL AFTER `keuangan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `setup_pjlab` enum('true','false') NULL DEFAULT NULL AFTER `pengeluaran`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `setup_otolokasi` enum('true','false') NULL DEFAULT NULL AFTER `setup_pjlab`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `setup_jam_kamin` enum('true','false') NULL DEFAULT NULL AFTER `setup_otolokasi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `setup_embalase` enum('true','false') NULL DEFAULT NULL AFTER `setup_jam_kamin`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `tracer_login` enum('true','false') NULL DEFAULT NULL AFTER `setup_embalase`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `display` enum('true','false') NULL DEFAULT NULL AFTER `tracer_login`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `set_harga_obat` enum('true','false') NULL DEFAULT NULL AFTER `display`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `set_penggunaan_tarif` enum('true','false') NULL DEFAULT NULL AFTER `set_harga_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `set_oto_ralan` enum('true','false') NULL DEFAULT NULL AFTER `set_penggunaan_tarif`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `biaya_harian` enum('true','false') NULL DEFAULT NULL AFTER `set_oto_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `biaya_masuk_sekali` enum('true','false') NULL DEFAULT NULL AFTER `biaya_harian`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `set_no_rm` enum('true','false') NULL DEFAULT NULL AFTER `biaya_masuk_sekali`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `billing_ralan` enum('true','false') NULL DEFAULT NULL AFTER `set_no_rm`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `billing_ranap` enum('true','false') NULL DEFAULT NULL AFTER `billing_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `jm_ranap_dokter` enum('true','false') NULL DEFAULT NULL AFTER `billing_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `igd` enum('true','false') NULL DEFAULT NULL AFTER `jm_ranap_dokter`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `barcoderalan` enum('true','false') NULL DEFAULT NULL AFTER `igd`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `barcoderanap` enum('true','false') NULL DEFAULT NULL AFTER `barcoderalan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `set_harga_obat_ralan` enum('true','false') NULL DEFAULT NULL AFTER `barcoderanap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `set_harga_obat_ranap` enum('true','false') NULL DEFAULT NULL AFTER `set_harga_obat_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `penyakit_pd3i` enum('true','false') NULL DEFAULT NULL AFTER `set_harga_obat_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `surveilans_pd3i` enum('true','false') NULL DEFAULT NULL AFTER `penyakit_pd3i`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `surveilans_ralan` enum('true','false') NULL DEFAULT NULL AFTER `surveilans_pd3i`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `diagnosa_pasien` enum('true','false') NULL DEFAULT NULL AFTER `surveilans_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `surveilans_ranap` enum('true','false') NULL DEFAULT NULL AFTER `diagnosa_pasien`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pny_takmenular_ranap` enum('true','false') NULL DEFAULT NULL AFTER `surveilans_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pny_takmenular_ralan` enum('true','false') NULL DEFAULT NULL AFTER `pny_takmenular_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `kunjungan_ralan` enum('true','false') NULL DEFAULT NULL AFTER `pny_takmenular_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rl32` enum('true','false') NULL DEFAULT NULL AFTER `kunjungan_ralan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rl33` enum('true','false') NULL DEFAULT NULL AFTER `rl32`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rl37` enum('true','false') NULL DEFAULT NULL AFTER `rl33`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rl38` enum('true','false') NULL DEFAULT NULL AFTER `rl37`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `harian_tindakan_dokter` enum('true','false') NULL DEFAULT NULL AFTER `rl38`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `sms` enum('true','false') NULL DEFAULT NULL AFTER `harian_tindakan_dokter`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `sidikjari` enum('true','false') NULL DEFAULT NULL AFTER `sms`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `jam_masuk` enum('true','false') NULL DEFAULT NULL AFTER `sidikjari`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `jadwal_pegawai` enum('true','false') NULL DEFAULT NULL AFTER `jam_masuk`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `parkir_barcode` enum('true','false') NULL DEFAULT NULL AFTER `jadwal_pegawai`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `set_nota` enum('true','false') NULL DEFAULT NULL AFTER `parkir_barcode`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `dpjp_ranap` enum('true','false') NULL DEFAULT NULL AFTER `set_nota`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `mutasi_barang` enum('true','false') NULL DEFAULT NULL AFTER `dpjp_ranap`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `rl36` enum('true','false') NULL DEFAULT NULL AFTER `rl34`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `grafik_per_perujuk` enum('true','false') NULL DEFAULT NULL AFTER `surat_pemesanan_non_medis`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `surat_balas` enum('true','false') NULL DEFAULT NULL AFTER `surat_sifat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `pcare_pemberian_tindakan` enum('true','false') NULL DEFAULT NULL AFTER `pcare_pemberian_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `kemenkes_sitt` enum('true','false') NULL DEFAULT NULL AFTER `password_asuransi`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `grafik_tb_hasilteshiv` enum('true','false') NULL DEFAULT NULL AFTER `grafik_tb_hasilakhirpengobatan`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `kadaluarsa_batch` enum('true','false') NULL DEFAULT NULL AFTER `grafik_tb_hasilteshiv`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `peminjam_piutang` enum('true','false') NULL DEFAULT NULL AFTER `penilaian_mcu`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `satu_sehat_kirim_clinicalimpression` enum('true','false') NULL DEFAULT NULL AFTER `konfirmasi_rekonsiliasi_obat`;

ALTER TABLE `user` MODIFY COLUMN IF EXISTS `template_persetujuan_penolakan_tindakan` enum('true','false') NULL DEFAULT NULL AFTER `laporan_anestesi`;

CREATE TABLE IF NOT EXISTS `user_password_smc`  (
  `id_user` varchar(700) NOT NULL,
  `tgl_ubah` datetime NOT NULL,
  PRIMARY KEY (`id_user`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

ALTER TABLE `utd_cekal_darah` DROP FOREIGN KEY IF EXISTS `utd_cekal_darah_ibfk_2`;

ALTER TABLE `utd_cekal_darah` ADD CONSTRAINT `utd_cekal_darah_ibfk_2` FOREIGN KEY IF NOT EXISTS (`petugas_pemusnahan`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `utd_donor` DROP FOREIGN KEY IF EXISTS `utd_donor_ibfk_1`;

ALTER TABLE `utd_donor` ADD CONSTRAINT `utd_donor_ibfk_1` FOREIGN KEY IF NOT EXISTS (`petugas_aftap`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `utd_donor` DROP FOREIGN KEY IF EXISTS `utd_donor_ibfk_2`;

ALTER TABLE `utd_donor` ADD CONSTRAINT `utd_donor_ibfk_2` FOREIGN KEY IF NOT EXISTS (`petugas_u_saring`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `utd_pemisahan_komponen` DROP FOREIGN KEY IF EXISTS `utd_pemisahan_komponen_ibfk_2`;

ALTER TABLE `utd_pemisahan_komponen` ADD CONSTRAINT `utd_pemisahan_komponen_ibfk_2` FOREIGN KEY IF NOT EXISTS (`nip`) REFERENCES `petugas` (`nip`) ON DELETE RESTRICT ON UPDATE CASCADE;

SET FOREIGN_KEY_CHECKS=1;