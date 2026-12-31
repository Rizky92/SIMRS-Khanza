<?php
    if(strpos(strtolower(rawurldecode($_SERVER['REQUEST_URI'])),"pages")){
        exit(header("Location:../index.php"));
    }
    $iyem = json_decode((string)encrypt_decrypt(isset($_GET['iyem'])?$_GET['iyem']:"","d"),true);
    $iyem = is_array($iyem)?$iyem:array();
?>
<div id="post">
    <div align="center" class="link">
        <a href=?act=InputSttskerja&action=TAMBAH>| Input Data |</a>
        <a href=?act=ListSttskerja>| List Data |</a>
        <a href=?act=HomeAdmin>| Menu Utama |</a>
    </div>
    <div class="entry">
        <form name="frm_pelatihan" onsubmit="return validasiIsi();" method="post" enctype="application/x-www-form-urlencoded">
            <?php
                /*
                $action   = isset($_GET['action'])?validTeks($_GET['action']):NULL;
                $stts     = validTeks(isset($iyem['stts'])?$iyem['stts']:NULL);
                if($action != "UBAH"){
                    $ktg          = "";
                    $indek        = "";
                    $hakcuti      = "";
                }else{
                    $_sql         = "SELECT * FROM stts_kerja WHERE stts_kerja.stts='$stts'";
                    $hasil        = bukaquery($_sql);
                    $baris        = mysqli_fetch_row($hasil);
                    if(!$baris){
                        $baris = array_fill(0,4,"");
                    }
                    $stts         = $baris[0];
                    $ktg          = $baris[1];
                    $indek        = $baris[2];
                    $hakcuti      = $baris[3];
                }
                echo"<input type=hidden name=stts value=$stts><input type=hidden name=action value=$action>";
            ?>
            <table width="100%" align="center">
                <tr class="head">
                    <td width="31%" >Status</td><td width="">:</td>
                    <td width="67%">
                        <input name="stts" class="text" onkeydown="setDefault(this, document.getElementById('MsgIsi1'));" type=text id="TxtIsi1" class="inputbox" value="<?php echo $stts;?>" size="10" maxlength="3" pattern="[a-zA-Z 0-9-]{1,3}" title=" a-z A-Z 0-9 (Maksimal 3 karakter)" autocomplete="off" required autofocus/>
                        <span id="MsgIsi1" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%" >Keterangan</td><td width="">:</td>
                    <td width="67%">
                        <input name="ktg" class="text" onkeydown="setDefault(this, document.getElementById('MsgIsi2'));" type=text id="TxtIsi2" class="inputbox" value="<?php echo $ktg;?>" size="40" maxlength="20" pattern="[a-zA-Z 0-9-]{1,20}" title=" a-z A-Z 0-9 (Maksimal 20 karakter)" autocomplete="off" required/>
                        <span id="MsgIsi2" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%" >Index Status</td><td width="">:</td>
                    <td width="67%">
                        <input name="indek" class="text" onkeydown="setDefault(this, document.getElementById('MsgIsi3'));" type=text id="TxtIsi3" class="inputbox" value="<?php echo $indek;?>" size="10" maxlength="2" pattern="[0-9]{1,2}" title=" 0-9 (Maksimal 2 karakter)" autocomplete="off" required/>
                        <span id="MsgIsi3" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%" >Hak Cuti</td><td width="">:</td>
                    <td width="67%">
                        <input name="hakcuti" class="text" onkeydown="setDefault(this, document.getElementById('MsgIsi4'));" type=text id="TxtIsi4" class="inputbox" value="<?php echo $hakcuti;?>" size="10" maxlength="2" pattern="[0-9]{1,2}" title=" 0-9 (Maksimal 2 karakter)" autocomplete="off" required/>
                        <span id="MsgIsi4" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
            </table>
            <div align="center"><input name=BtnSimpan type=submit class="button" value="SIMPAN">&nbsp<input name=BtnKosong type=reset class="button" value="KOSONG"></div>
            <?php
                $BtnSimpan=isset($_POST['BtnSimpan'])?$_POST['BtnSimpan']:NULL;
                if (isset($BtnSimpan)) {
                    $stts    = validTeks(trim(isset($_POST['stts'])?$_POST['stts']:""));
                    $ktg     = validTeks(trim(isset($_POST['ktg'])?$_POST['ktg']:""));
                    $indek   = validangka(trim(isset($_POST['indek'])?$_POST['indek']:""));
                    $hakcuti = validangka(trim(isset($_POST['hakcuti'])?$_POST['hakcuti']:""));
                    if ((isset($stts))&&(isset($ktg))&&(isset($indek))&&(isset($hakcuti))) {
                        switch($action) {
                            case "TAMBAH":
                                try {
                                    Tambah(" stts_kerja "," '$stts','$ktg','$indek','$hakcuti' "," status kerja ");
                                    echo"<html><head><title></title><meta http-equiv='refresh' content='1;URL=?act=InputSttskerja&action=TAMBAH'></head><body></body></html>";
                                } catch(mysqli_sql_exception $e) {
                                    if($e->getCode()==1062){
                                        echo "<b style='color:red'>Status kerja sudah ada..!!!</b>";
                                    }else{
                                        echo "<b style='color:red'>Gagal menyimpan</b>";
                                    }
                                }
                                break;
                            case "UBAH":
                                try {
                                    Ubah(" stts_kerja "," ktg='$ktg',indek='$indek',hakcuti='$hakcuti' WHERE stts='$stts' "," status kerja ");
                                    echo"<html><head><title></title><meta http-equiv='refresh' content='2;URL=?act=ListSttskerja'></head><body></body></html>";
                                } catch(mysqli_sql_exception $e) {
                                    echo "<b style='color:red'>Gagal mengubah</b>";
                                }
                                break;
                        }
                    }else{
                        echo 'Semua field harus isi..!!';
                    }
                }
                */
            $action        = isset($_GET['action']) ? $_GET['action'] : null;
            $stts          = isset($_GET['stts']) ? $_GET['stts'] : null;
            $stts          = validTeks(str_replace('_', ' ', $stts));
            $ktg           = '';
            $indek         = '';
            $hakcuti       = '';
            $cuti_besar    = '';
            $hakcuti_besar = '';
            $izin          = '';
            $hakizin       = '';
            $max_menit     = '';
            $bebas_scanlog = 'Tidak';

            if ($action === 'UBAH') {
                $_sql          = sprintf("select stts_kerja.stts, stts_kerja.ktg, stts_kerja.indek, stts_kerja.hakcuti, stts_kerja.cuti_besar, stts_kerja.hakcuti_besar, stts_kerja.izin, stts_kerja.hakizin, stts_kerja.max_menit, stts_kerja.bebas_scanlog from stts_kerja where stts_kerja.stts = '%s'", $stts);
                $hasil         = bukaquery($_sql);
                $baris         = mysqli_fetch_row($hasil);
                $stts          = $baris[0];
                $ktg           = $baris[1];
                $indek         = $baris[2];
                $hakcuti       = $baris[3];
                $cuti_besar    = $baris[4];
                $hakcuti_besar = $baris[5];
                $izin          = $baris[6];
                $hakizin       = $baris[7];
                $max_menit     = $baris[8];
                $bebas_scanlog = $baris[9];
            }
            ?>
            <input type="hidden" name="stts" value="<?= $stts ?>">
            <table width="100%" align="center">
                <tr class="head">
                    <td width="31%">Status</td>
                    <td width="">:</td>
                    <td width="67%">
                        <input name="stts" class="text inputbox" onkeydown="setDefault(this, document.getElementById('MsgIsi1'));" type="text" id="TxtIsi1" value="<?= $stts ?>" size="10" maxlength="3" pattern="[a-zA-Z 0-9-]{1,3}" title=" a-z A-Z 0-9 (Maksimal 3 karakter)" autocomplete="off" required autofocus />
                        <span id="MsgIsi1" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Keterangan</td>
                    <td width="">:</td>
                    <td width="67%">
                        <input name="ktg" class="text inputbox" onkeydown="setDefault(this, document.getElementById('MsgIsi2'));" type="text" id="TxtIsi2" value="<?= $ktg ?>" size="40" maxlength="20" pattern="[a-zA-Z 0-9-]{1,20}" title=" a-z A-Z 0-9 (Maksimal 3 karakter)" autocomplete="off" required />
                        <span id="MsgIsi2" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Index Status</td>
                    <td width="">:</td>
                    <td width="67%">
                        <input name="indek" class="text inputbox" onkeydown="setDefault(this, document.getElementById('MsgIsi3'));" type="text" id="TxtIsi3" value="<?= $indek ?>" size="10" maxlength="3" pattern="[a-zA-Z 0-9-]{1,3}" title=" a-z A-Z 0-9 (Maksimal 3 karakter)" autocomplete="off" required />
                        <span id="MsgIsi3" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Hak Cuti Tahunan</td>
                    <td width="">:</td>
                    <td width="67%">
                        <input name="hakcuti" class="text inputbox" onkeydown="setDefault(this, document.getElementById('MsgIsi4'));" type="text" id="TxtIsi4" value="<?= $hakcuti ?>" size="10" maxlength="3" pattern="[a-zA-Z 0-9-]{1,3}" title=" a-z A-Z 0-9 (Maksimal 3 karakter)" autocomplete="off" required />
                        <span id="MsgIsi4" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Cuti Besar</td>
                    <td width="">:</td>
                    <td width="67%">
                        <select name="cuti_besar" class="text3" style="width: 95%">
                            <option value=""></option>
                            <option value="Tidak Ada" <?= $cuti_besar === 'Tidak Ada' ? 'selected' : '' ?>>Tidak Ada</option>
                            <option value="10 Tahun Dari TMT" <?= $cuti_besar === '10 Tahun Dari TMT' ? 'selected' : '' ?>>10 Tahun Dari TMT Kerja</option>
                        </select>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Hak Cuti Besar</td>
                    <td width="">:</td>
                    <td width="67%">
                        <input name="hakcuti_besar" class="text inputbox" onkeydown="setDefault(this, document.getElementById('MsgIsi5'));" type="text" id="TxtIsi5" value="<?= $hakcuti_besar ?>" size="10" maxlength="3" pattern="[a-zA-Z 0-9-]{1,3}" title=" a-z A-Z 0-9 (Maksimal 3 karakter)" autocomplete="off" required />
                        <span id="MsgIsi5" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Izin Kerja</td>
                    <td width="">:</td>
                    <td width="67%">
                        <select name="izin" class="text3" style="width: 95%">
                            <option value=""></option>
                            <option value="Tidak Ada" <?= $izin === 'Tidak Ada' ? 'selected' : '' ?>>Tidak Ada</option>
                            <?php /* <option value="1 Bulan TMT" <?= $izin === '1 Bulan TMT' ? 'selected' : '' ?>>1 Bulan TMT Kerja</option> */ ?>
                            <option value="3 Bulan TMT" <?= $izin === '3 Bulan TMT' ? 'selected' : '' ?>>3 Bulan TMT Kerja</option>
                            <?php /* <option value="6 Bulan TMT" <?= $izin === '6 Bulan TMT' ? 'selected' : '' ?>>6 Bulan TMT Kerja</option> */ ?>
                            <?php /* <option value="12 Bulan TMT" <?= $izin === '12 Bulan TMT' ? 'selected' : '' ?>>12 Bulan TMT Kerja</option> */ ?>
                            <?php /* <option value="1 Bulan per Tahun" <?= $izin === '1 Bulan per Tahun' ? 'selected' : '' ?>>1 Bulan per Tahun Kerja</option> */ ?>
                            <option value="3 Bulan per Tahun" <?= $izin === '3 Bulan per Tahun' ? 'selected' : '' ?>>3 Bulan per Tahun Kerja</option>
                            <?php /* <option value="6 Bulan per Tahun" <?= $izin === '6 Bulan per Tahun' ? 'selected' : '' ?>>6 Bulan per Tahun Kerja</option> */ ?>
                            <?php /* <option value="12 Bulan per Tahun" <?= $izin === '12 Bulan per Tahun' ? 'selected' : '' ?>>12 Bulan per Tahun Kerja</option> */ ?>
                        </select>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Hak Izin Kerja (per Kategori)</td>
                    <td width="">:</td>
                    <td width="67%">
                        <input name="hakizin" class="text inputbox" onkeydown="setDefault(this, document.getElementById('MsgIsi7'));" type="text" id="TxtIsi5" value="<?= $hakizin ?>" size="10" maxlength="3" pattern="[a-zA-Z 0-9-]{1,3}" title=" a-z A-Z 0-9 (Maksimal 3 karakter)" autocomplete="off" required />
                        <span id="MsgIsi7" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Maksimal Lama Izin Kerja (menit)</td>
                    <td width="">:</td>
                    <td width="67%">
                        <input name="max_menit" class="text inputbox" onkeydown="setDefault(this, document.getElementById('MsgIsi8'));" type="text" id="TxtIsi5" value="<?= $max_menit ?>" size="10" maxlength="4" pattern="[a-zA-Z 0-9-]{1,4}" title=" a-z A-Z 0-9 (Maksimal 4 karakter)" autocomplete="off" required />
                        <span id="MsgIsi8" style="color:#CC0000; font-size:10px;"></span>
                    </td>
                </tr>
                <tr class="head">
                    <td width="31%">Bebas Scanlog</td>
                    <td width="">:</td>
                    <td width="67%">
                        <select name="bebas_scanlog" class="text3" style="width: 95%">
                            <option value="Tidak" <?= $bebas_scanlog === 'Tidak' ? 'selected' : '' ?>>Tidak, presensi mengikuti scanlog</option>
                            <option value="Ya" <?= $bebas_scanlog === 'Ya' ? 'selected' : '' ?>>Ya, presensi mengikuti jadwal</option>
                        </select>
                    </td>
                </tr>
            </table>

            <div>
                <center>
                    <button type="submit" name="BtnSimpan" class="button">
                        <span>&nbsp;&nbsp;SIMPAN&nbsp;&nbsp;</span>
                    </button>
                </center>
            </div>

            <?php
            $simpan = isset($_POST['BtnSimpan']) ? $_POST['BtnSimpan'] : null;
            if ($simpan !== null) {
                $stts          = validTeks(trim($_POST['stts']));
                $ktg           = validTeks(trim($_POST['ktg']));
                $indek         = validTeks(trim($_POST['indek']));
                $hakcuti       = validTeks(trim($_POST['hakcuti']));
                $cuti_besar    = validTeks(trim($_POST['cuti_besar']));
                $hakcuti_besar = validTeks(trim($_POST['hakcuti_besar']));
                $izin          = validTeks(trim($_POST['izin']));
                $hakizin       = validTeks(trim($_POST['hakizin']));
                $max_menit     = validTeks(trim($_POST['max_menit']));
                $bebas_scanlog = validTeks(trim($_POST['bebas_scanlog']));
                if ($stts !== '' && $ktg !== '' && $indek !== '' && $hakcuti !== '' && $cuti_besar !== '' && $hakcuti_besar !== '' && $izin !== '' && $hakizin !== '' && $max_menit !== '' && $bebas_scanlog !== '') {
                    switch ($action) {
                        case 'TAMBAH':
                            try {
                                bukaquery2(sprintf("insert into stts_kerja (stts, ktg, indek, hakcuti, cuti_besar, hakcuti_besar, izin, hakizin, max_menit, bebas_scanlog) values ('%s', '%s', %s, %s, '%s', %s, '%s', %s, %s, '%s')", $stts, $ktg, $indek, $hakcuti, $cuti_besar, $hakcuti_besar, $izin, $hakizin, $max_menit, $bebas_scanlog));
                                echo <<<'HTML'
                                    <meta http-equiv="refresh" content="1;URL=?act=InputSttskerja&action=TAMBAH">
                                    HTML;
                            } catch (mysqli_sql_exception $e) {
                                if ($e->getCode() === 1062) {
                                    echo <<<'HTML'
                                        <b style="color: red">Status kerja sudah ada..!!</b>
                                        HTML;
                                } else {
                                    echo <<<'HTML'
                                        <b style="color: red">Gagal menyimpan..!!</b>
                                        HTML;
                                }
                            }
                            break;
                        case 'UBAH':
                            try {
                                bukaquery2(sprintf("update stts_kerja set ktg = '%s', indek = %s, hakcuti = %s, cuti_besar = '%s', hakcuti_besar = %s, izin = '%s', hakizin = %s, max_menit = %s, bebas_scanlog = '%s' where stts = '%s'",
                                    $ktg, $indek, $hakcuti, $cuti_besar, $hakcuti_besar, $izin, $hakizin, $max_menit, $bebas_scanlog, $stts
                                ));
                                echo <<<'HTML'
                                    <meta http-equiv="refresh" content="1;URL=?act=ListSttskerja&action=UBAH">
                                    HTML;
                            } catch (mysqli_sql_exception $e) {
                                echo <<<'HTML'
                                    <b style="color: red">Gagal menyimpan..!!</b>
                                    HTML;
                            }
                            break;
                    }
                } else {
                    echo 'Semua Field harus diisi..!!';
                }
            }
            ?>
        </form>
    </div>
</div>
