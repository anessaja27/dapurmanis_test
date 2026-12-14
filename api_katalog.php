<?php
header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');

$host = "localhost";
$user = "root";
$pass = "";
$db = "db_dapurmanis";

$conn = mysqli_connect($host, $user, $pass, $db);

if (!$conn) {
    http_response_code(500);
    echo json_encode(["status" => "error", "pesan" => "Koneksi database gagal: " . mysqli_connect_error()]);
    exit;
}

mysqli_set_charset($conn, "utf8mb4");

$aksi = isset($_GET['aksi']) ? $_GET['aksi'] : 'katalog';

/**
 * Ambil konfigurasi toko & tarif ongkir dari tabel pengaturan_toko (fallback aman jika belum migrasi)
 */
function ambilPengaturanToko($conn) {
    $default = [
        "nama_toko" => "Dapur Manis Bakery & Patisserie",
        "alamat_toko" => "Jl. Cempaka Manis No. 45, Surabaya",
        "latitude" => -7.3114000,
        "longitude" => 112.7289000,
        "ongkir_dasar" => 5000.0,
        "jarak_dasar_km" => 2.0,
        "tarif_per_km" => 2500.0
    ];
    $q = @mysqli_query($conn, "SELECT * FROM pengaturan_toko WHERE id_toko = 1 LIMIT 1");
    if ($q && $row = mysqli_fetch_assoc($q)) {
        return [
            "nama_toko" => $row['nama_toko'],
            "alamat_toko" => $row['alamat_toko'],
            "latitude" => (float) $row['latitude'],
            "longitude" => (float) $row['longitude'],
            "ongkir_dasar" => (float) $row['ongkir_dasar'],
            "jarak_dasar_km" => (float) $row['jarak_dasar_km'],
            "tarif_per_km" => (float) $row['tarif_per_km']
        ];
    }
    return $default;
}

/**
 * Hitung jarak Haversine (km) & ongkir berdasarkan koordinat tujuan
 */
function hitungOngkirDariKoordinat($conn, $latTujuan, $lngTujuan) {
    $toko = ambilPengaturanToko($conn);
    $lat1 = $toko['latitude'];
    $lon1 = $toko['longitude'];
    $lat2 = (float) $latTujuan;
    $lon2 = (float) $lngTujuan;

    // Coba gunakan Stored Function MySQL terlebih dahulu
    $qFn = @mysqli_query($conn, "SELECT fn_hitung_jarak_km($lat1, $lon1, $lat2, $lon2) AS jarak");
    if ($qFn && $rowFn = mysqli_fetch_assoc($qFn)) {
        $jarakKm = (float) $rowFn['jarak'];
        $qOngkirFn = @mysqli_query($conn, "SELECT fn_hitung_ongkir($jarakKm) AS ongkir");
        if ($qOngkirFn && $rowOng = mysqli_fetch_assoc($qOngkirFn)) {
            return [
                "jarak_km" => $jarakKm,
                "ongkir" => (float) $rowOng['ongkir'],
                "toko" => $toko
            ];
        }
    }

    // Fallback Haversine di PHP jika stored function belum dimigrasi
    $rEarth = 6371.0;
    $dLat = deg2rad($lat2 - $lat1);
    $dLon = deg2rad($lon2 - $lon1);
    $a = sin($dLat / 2) * sin($dLat / 2) +
         cos(deg2rad($lat1)) * cos(deg2rad($lat2)) *
         sin($dLon / 2) * sin($dLon / 2);
    $c = 2 * atan2(sqrt($a), sqrt(1 - $a));
    $jarakKm = round($rEarth * $c, 2);

    if ($jarakKm <= $toko['jarak_dasar_km']) {
        $ongkir = $toko['ongkir_dasar'];
    } else {
        $tambahanKm = (int) ceil($jarakKm - $toko['jarak_dasar_km']);
        $ongkir = $toko['ongkir_dasar'] + ($tambahanKm * $toko['tarif_per_km']);
    }

    return [
        "jarak_km" => $jarakKm,
        "ongkir" => (float) $ongkir,
        "toko" => $toko
    ];
}

/**
 * Hitung ongkir dari jarak km menggunakan Stored Function MySQL atau fallback PHP
 */
function hitungOngkirDariJarak($conn, $jarakKm) {
    $toko = ambilPengaturanToko($conn);
    $jarakKm = round((float) $jarakKm, 2);

    $qOngkirFn = @mysqli_query($conn, "SELECT fn_hitung_ongkir($jarakKm) AS ongkir");
    if ($qOngkirFn && $rowOng = mysqli_fetch_assoc($qOngkirFn)) {
        return [
            "jarak_km" => $jarakKm,
            "ongkir" => (float) $rowOng['ongkir'],
            "toko" => $toko
        ];
    }

    if ($jarakKm <= $toko['jarak_dasar_km']) {
        $ongkir = $toko['ongkir_dasar'];
    } else {
        $tambahanKm = (int) ceil($jarakKm - $toko['jarak_dasar_km']);
        $ongkir = $toko['ongkir_dasar'] + ($tambahanKm * $toko['tarif_per_km']);
    }

    return [
        "jarak_km" => $jarakKm,
        "ongkir" => (float) $ongkir,
        "toko" => $toko
    ];
}

// ============================================================
// AKSI 0: HITUNG ONGKIR BERDASARKAN JARAK PETA / RUTE
// ============================================================
if ($aksi === 'hitung_ongkir') {
    if (isset($_GET['jarak_km']) && is_numeric($_GET['jarak_km'])) {
        $hasil = hitungOngkirDariJarak($conn, (float) $_GET['jarak_km']);
        echo json_encode([
            "status" => "sukses",
            "jarak_km" => $hasil['jarak_km'],
            "ongkir" => $hasil['ongkir'],
            "toko" => $hasil['toko']
        ], JSON_UNESCAPED_UNICODE);
        exit;
    }

    $lat = isset($_GET['lat']) ? (float) $_GET['lat'] : null;
    $lng = isset($_GET['lng']) ? (float) $_GET['lng'] : null;
    if ($lat === null || $lng === null) {
        echo json_encode(["status" => "error", "pesan" => "Koordinat tujuan (lat, lng) atau jarak_km wajib diisi"]);
        exit;
    }
    $hasil = hitungOngkirDariKoordinat($conn, $lat, $lng);
    echo json_encode([
        "status" => "sukses",
        "jarak_km" => $hasil['jarak_km'],
        "ongkir" => $hasil['ongkir'],
        "toko" => $hasil['toko']
    ], JSON_UNESCAPED_UNICODE);
    exit;
}

// ============================================================
// AKSI 1: SIMPAN PESANAN BARU (DENGAN MULTI ADD-ON) KE DATABASE
// ============================================================
if ($aksi === 'simpan_pesanan' && $_SERVER['REQUEST_METHOD'] === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    if (!$input) {
        echo json_encode(["status" => "error", "pesan" => "Data pesanan tidak valid"]);
        exit;
    }

    $noOrder = mysqli_real_escape_string($conn, $input['noOrder']);
    $nama = mysqli_real_escape_string($conn, $input['nama']);
    $telepon = mysqli_real_escape_string($conn, $input['telepon']);
    $alamat = mysqli_real_escape_string($conn, $input['alamat']);
    $opsiPengiriman = mysqli_real_escape_string($conn, $input['opsiPengiriman']);
    $tanggalKirim = mysqli_real_escape_string($conn, $input['tanggal']);
    $waktuKirim = mysqli_real_escape_string($conn, $input['waktu']);
    $catatan = mysqli_real_escape_string($conn, $input['catatan']);
    $metodeBayar = mysqli_real_escape_string($conn, $input['metodeBayar']);
    $subtotal = (float) $input['subtotal'];
    $diskon = (float) $input['diskon'];
    $ongkir = (float) $input['ongkir'];
    $total = (float) $input['total'];
    $kodeVoucher = !empty($input['voucher']) ? mysqli_real_escape_string($conn, $input['voucher']) : null;

    // 1. Cek atau tambahkan pelanggan
    $idPelanggan = "NULL";
    $qPel = mysqli_query($conn, "SELECT id_pelanggan FROM pelanggan WHERE no_telepon = '$telepon' LIMIT 1");
    if ($rowPel = mysqli_fetch_assoc($qPel)) {
        $idPelanggan = (int) $rowPel['id_pelanggan'];
    } else {
        $insPel = mysqli_query($conn, "INSERT INTO pelanggan (nama_pelanggan, no_telepon, alamat, kota, tanggal_daftar, poin_loyalitas) VALUES ('$nama', '$telepon', '$alamat', 'Surabaya', CURDATE(), 10)");
        if ($insPel) {
            $idPelanggan = mysqli_insert_id($conn);
        }
    }

    // 2. Cek ID Voucher (Pastikan belum kedaluwarsa & kuota masih ada)
    $idVoucher = "NULL";
    if ($kodeVoucher) {
        $qVoc = mysqli_query($conn, "SELECT id_voucher FROM voucher_promo WHERE kode_voucher = '$kodeVoucher' AND status_voucher = 'Aktif' AND kuota > 0 AND CURDATE() BETWEEN tgl_mulai AND tgl_berakhir LIMIT 1");
        if ($rowVoc = mysqli_fetch_assoc($qVoc)) {
            $idVoucher = (int) $rowVoc['id_voucher'];
            // Kurangi kuota voucher secara otomatis
            mysqli_query($conn, "UPDATE voucher_promo SET kuota = GREATEST(0, kuota - 1) WHERE id_voucher = $idVoucher");
        }
    }

    // 3. Simpan ke tabel pesanan (dukung kolom koordinat & jarak jika sudah dimigrasi)
    $latTujuan = isset($input['latitude']) && $input['latitude'] !== null ? (float) $input['latitude'] : null;
    $lngTujuan = isset($input['longitude']) && $input['longitude'] !== null ? (float) $input['longitude'] : null;
    $jarakKm = isset($input['jarakKm']) && $input['jarakKm'] !== null ? (float) $input['jarakKm'] : null;

    // Jika delivery dan jarakKm belum dikirim, fallback hitung dari koordinat di server
    if ($opsiPengiriman === 'delivery' && ($jarakKm === null || $jarakKm <= 0) && $latTujuan !== null && $lngTujuan !== null) {
        $hitungServer = hitungOngkirDariKoordinat($conn, $latTujuan, $lngTujuan);
        $jarakKm = $hitungServer['jarak_km'];
    }

    $hasGeoCols = false;
    $chkGeo = @mysqli_query($conn, "SHOW COLUMNS FROM pesanan LIKE 'jarak_km'");
    if ($chkGeo && mysqli_num_rows($chkGeo) > 0) {
        $hasGeoCols = true;
    }

    if ($hasGeoCols) {
        $latSql = ($latTujuan !== null) ? $latTujuan : "NULL";
        $lngSql = ($lngTujuan !== null) ? $lngTujuan : "NULL";
        $jarakSql = ($jarakKm !== null) ? $jarakKm : "NULL";
        $sqlPesanan = "INSERT INTO pesanan 
            (no_order, id_pelanggan, id_voucher, tanggal_pesanan, tanggal_kirim, waktu_kirim, opsi_pengiriman, alamat_tujuan, latitude_tujuan, longitude_tujuan, jarak_km, catatan_pesanan, metode_bayar, subtotal_produk, diskon_voucher, ongkos_kirim, total_bayar, status_pesanan)
            VALUES 
            ('$noOrder', $idPelanggan, $idVoucher, NOW(), '$tanggalKirim', '$waktuKirim', '$opsiPengiriman', '$alamat', $latSql, $lngSql, $jarakSql, '$catatan', '$metodeBayar', $subtotal, $diskon, $ongkir, $total, 'Menunggu Konfirmasi')";
    } else {
        $sqlPesanan = "INSERT INTO pesanan 
            (no_order, id_pelanggan, id_voucher, tanggal_pesanan, tanggal_kirim, waktu_kirim, opsi_pengiriman, alamat_tujuan, catatan_pesanan, metode_bayar, subtotal_produk, diskon_voucher, ongkos_kirim, total_bayar, status_pesanan)
            VALUES 
            ('$noOrder', $idPelanggan, $idVoucher, NOW(), '$tanggalKirim', '$waktuKirim', '$opsiPengiriman', '$alamat', '$catatan', '$metodeBayar', $subtotal, $diskon, $ongkir, $total, 'Menunggu Konfirmasi')";
    }

    if (mysqli_query($conn, $sqlPesanan)) {
        $idPesananBaru = mysqli_insert_id($conn);

        // 4. Simpan item ke detail_pesanan & semua add-on ke detail_pesanan_addon
        if (!empty($input['items']) && is_array($input['items'])) {
            foreach ($input['items'] as $item) {
                $idVarian = !empty($item['idVarianDb']) ? (int) $item['idVarianDb'] : 1;
                $tulisanKue = !empty($item['tulisanKue']) ? "'" . mysqli_real_escape_string($conn, $item['tulisanKue']) . "'" : "NULL";
                $qty = (int) $item['jumlah'];
                $hargaSat = (float) $item['hargaAngka'];
                $subItem = $hargaSat * $qty;

                $insDetail = mysqli_query($conn, "INSERT INTO detail_pesanan (id_pesanan, id_varian, tulisan_kue, qty, harga_satuan, subtotal_item)
                                                  VALUES ($idPesananBaru, $idVarian, $tulisanKue, $qty, $hargaSat, $subItem)");

                if ($insDetail) {
                    $idDetailBaru = mysqli_insert_id($conn);

                    // Simpan seluruh add-on yang dipilih untuk kue ini ke tabel detail_pesanan_addon
                    if (!empty($item['addons']) && is_array($item['addons'])) {
                        foreach ($item['addons'] as $ad) {
                            $idAddonDb = !empty($ad['idDb']) ? (int) $ad['idDb'] : 0;
                            $hargaAd = isset($ad['harga']) ? (float) $ad['harga'] : 0;
                            if ($idAddonDb > 0) {
                                mysqli_query($conn, "INSERT INTO detail_pesanan_addon (id_detail, id_addon, harga_addon)
                                                     VALUES ($idDetailBaru, $idAddonDb, $hargaAd)");
                            }
                        }
                    }
                }
            }
        }

        echo json_encode(["status" => "sukses", "id_pesanan" => $idPesananBaru, "no_order" => $noOrder]);
    } else {
        echo json_encode(["status" => "error", "pesan" => mysqli_error($conn)]);
    }
    exit;
}

// ============================================================
// AKSI 2: AMBIL DATA KATALOG, PROMO (OTOMATIS FILTER TENGGAT WAKTU), & ADD-ON
// ============================================================

// 1. Ambil Promo / Voucher yang MASIH BERLAKU HARI INI (Otomatis berdasarkan tgl_mulai & tgl_berakhir)
$promoList = [];
$qPromo = mysqli_query($conn, "
    SELECT * FROM voucher_promo 
    WHERE status_voucher = 'Aktif' 
      AND kuota > 0 
      AND CURDATE() BETWEEN tgl_mulai AND tgl_berakhir 
    ORDER BY id_voucher ASC
");
while ($v = mysqli_fetch_assoc($qPromo)) {
    $promoList[] = [
        "id_voucher" => (int) $v['id_voucher'],
        "icon" => $v['icon_promo'],
        "badge" => $v['badge_teks'],
        "badgeClass" => $v['badge_class'],
        "judul" => $v['judul_promo'],
        "deskripsi" => $v['deskripsi_promo'],
        "durasi" => "Berlaku s/d " . date('d M Y', strtotime($v['tgl_berakhir'])),
        "kode" => $v['kode_voucher'],
        "tipe" => $v['tipe_potongan'],
        "nilai" => (float) $v['nilai_potongan'],
        "minBelanja" => (float) $v['min_belanja'],
        "tglMulai" => $v['tgl_mulai'],
        "tglBerakhir" => $v['tgl_berakhir']
    ];
}

// 2. Ambil Add-on Kue
$addonList = [];
$qAddon = mysqli_query($conn, "SELECT * FROM addon_kue ORDER BY id_addon ASC");
while ($a = mysqli_fetch_assoc($qAddon)) {
    $hargaAddon = (float) $a['harga_addon'];
    $addonList[] = [
        "id" => $a['kode_addon'],
        "idDb" => (int) $a['id_addon'],
        "nama" => $a['nama_addon'],
        "harga" => $hargaAddon,
        "icon" => $a['icon_addon'],
        "gratis" => ($a['is_gratis'] == 1 || $hargaAddon == 0),
        "stok" => (int) $a['stok_addon']
    ];
}

// 3. Ambil Produk beserta Varian Porsinya
$produkList = [];
$qProduk = mysqli_query($conn, "
    SELECT p.*, k.kode_kategori 
    FROM produk p
    JOIN kategori k ON p.id_kategori = k.id_kategori
    WHERE p.status_aktif = 'Aktif'
    ORDER BY p.id_produk ASC
");

while ($p = mysqli_fetch_assoc($qProduk)) {
    $idProduk = (int) $p['id_produk'];

    $porsiList = [];
    $qVarian = mysqli_query($conn, "
        SELECT * FROM varian_porsi 
        WHERE id_produk = $idProduk 
        ORDER BY FIELD(kode_porsi, 'slice', 'half', 'whole'), id_varian ASC
    ");

    while ($vp = mysqli_fetch_assoc($qVarian)) {
        $porsiList[] = [
            "id" => $vp['kode_porsi'],
            "idVarianDb" => (int) $vp['id_varian'],
            "nama" => $vp['nama_porsi'],
            "sub" => $vp['keterangan_porsi'],
            "harga" => (float) $vp['harga_jual'],
            "icon" => $vp['icon_porsi'],
            "stok" => (int) $vp['stok']
        ];
    }

    $hargaAwal = count($porsiList) > 0 ? $porsiList[0]['harga'] : 0;

    $produkList[] = [
        "id" => $idProduk,
        "nama" => $p['nama_produk'],
        "kategori" => $p['kode_kategori'],
        "deskripsi" => $p['deskripsi'],
        "harga" => "Rp " . number_format($hargaAwal, 0, ',', '.'),
        "gambar" => $p['gambar'],
        "porsi" => $porsiList
    ];
}

$tokoConfig = ambilPengaturanToko($conn);

echo json_encode([
    "status" => "sukses",
    "toko" => $tokoConfig,
    "promo" => $promoList,
    "addon" => $addonList,
    "produk" => $produkList
], JSON_UNESCAPED_UNICODE);
?>