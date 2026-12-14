<?php
// ============================================================================
// INDEX.PHP - Panel Admin, Kasir, Dapur & Analitik "Dapur Manis"
// Mendukung Multi Add-on, Tenggat Waktu Voucher Otomatis & CRUD Voucher Lengkap
// ============================================================================

session_start();

$host = "localhost";
$db = "db_dapurmanis";

$pesanNotif = "";
$tipeNotif = "sukses";

// PROSES LOGIN
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['aksi']) && $_POST['aksi'] === 'login') {
    $usernameInput = trim($_POST['username']);
    $passwordInput = $_POST['password'];

    $dbUser = "";
    $roleName = "";
    if ($usernameInput === 'admin_dapur') {
        $dbUser = 'admin_dapur';
        $roleName = 'Administrator';
    } elseif ($usernameInput === 'kasir_dapur') {
        $dbUser = 'kasir_dapur';
        $roleName = 'Kasir Toko';
    } elseif ($usernameInput === 'baker_dapur') {
        $dbUser = 'baker_dapur';
        $roleName = 'Baker / Staf Dapur';
    }

    if ($dbUser) {
        $testConn = @mysqli_connect($host, $dbUser, $passwordInput, $db);
        if ($testConn) {
            $_SESSION['user_db'] = $dbUser;
            $_SESSION['role_name'] = $roleName;
            $_SESSION['username'] = $usernameInput;
            $_SESSION['pass_db'] = $passwordInput;
            mysqli_close($testConn);
            header("Location: index.php");
            exit;
        } else {
            $pesanNotif = "Password salah atau hak akses ditolak oleh MySQL!";
            $tipeNotif = "error";
        }
    } else {
        $pesanNotif = "Username role tidak ditemukan!";
        $tipeNotif = "error";
    }
}

// PROSES LOGOUT
if (isset($_GET['logout'])) {
    session_destroy();
    header("Location: index.php");
    exit;
}

// Jika belum login, tampilkan Halaman Login
if (!isset($_SESSION['user_db'])):
    ?>
    <!DOCTYPE html>
    <html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login Dashboard - Dapur Manis</title>
        <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
        <link rel="stylesheet" href="style.css?v=6">
    </head>
    <body class="login-body">
        <div class="login-card">
            <div class="login-brand">
                <h2><img src="../assets/images/logo_dapurmanis.png" alt="Logo Dapur Manis" style="width:40px; height:40px; object-fit:contain; vertical-align:middle; margin-right:8px;">Dapur Manis</h2>
                <p>Silakan login sesuai role akun database Anda</p>
            </div>

            <?php if ($pesanNotif): ?>
                    <div class="alert-box error" style="margin-bottom: 16px;">
                        <span><i class="fa-solid fa-circle-exclamation"></i></span> <?= htmlspecialchars($pesanNotif) ?>
                    </div>
            <?php endif; ?>

            <form method="POST" action="index.php">
                <input type="hidden" name="aksi" value="login">
                <div class="form-group">
                    <label>Pilih Role Akun Database</label>
                    <select name="username" class="select-box" style="width:100%; padding:11px;" required>
                        <option value="admin_dapur">admin_dapur (Administrator - Hak Penuh)</option>
                        <option value="kasir_dapur">kasir_dapur (Kasir Toko - Katalog & Pesanan)</option>
                        <option value="baker_dapur">baker_dapur (Baker - Staf Dapur & Stok)</option>
                    </select>
                </div>
                <div class="form-group" style="margin-top: 14px;">
                    <label>Password Akun</label>
                    <input type="password" name="password" class="input-num" style="width:100%; padding:11px;" placeholder="Masukkan password..." required>
                    <small style="color:var(--text-muted); display:block; margin-top:6px;">Contoh: <strong>A</strong> / <strong>K</strong> / <strong>B</strong></small>
                </div>
                <button type="submit" class="btn-action" style="width:100%; padding:12px; margin-top:20px; font-size:14px;">Masuk ke Dashboard <i class="fa-solid fa-arrow-right" style="margin-left:6px;"></i></button>
            </form>
            <div style="text-align:center; margin-top:20px;">
                <a href="../index.html" style="color:var(--primary); font-weight:700; font-size:13px; text-decoration:none;"><i class="fa-solid fa-arrow-left" style="margin-right:6px;"></i> Kembali ke Website Storefront</a>
            </div>
        </div>
    </body>
    </html>
    <?php
    exit;
endif;

// KONEKSI MENGGUNAKAN USER YANG SEDANG LOGIN
$activeUser = $_SESSION['user_db'];
$activePass = $_SESSION['pass_db'];

$connActive = @mysqli_connect($host, $activeUser, $activePass, $db);
if (!$connActive) {
    die("Koneksi database ditolak oleh MySQL untuk user <strong>$activeUser</strong>: " . mysqli_connect_error());
}
mysqli_set_charset($connActive, "utf8mb4");

// PROSES POST (CRUD PRODUK, VARIAN, PESANAN, & VOUCHER)
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['aksi'])) {
    $aksi = $_POST['aksi'];

    // --- CRUD PRODUK ---
    if ($aksi === 'tambah_produk') {
        $idKategori = (int) $_POST['id_kategori'];
        $namaProduk = mysqli_real_escape_string($connActive, $_POST['nama_produk']);
        $deskripsi = mysqli_real_escape_string($connActive, $_POST['deskripsi']);

        $gambar = '';
        $uploadError = '';

        // Proses upload file foto dari komputer admin ke folder ../images/
        if (isset($_FILES['gambar_file']) && $_FILES['gambar_file']['error'] === UPLOAD_ERR_OK) {
            $fileTmp = $_FILES['gambar_file']['tmp_name'];
            $fileName = $_FILES['gambar_file']['name'];
            $fileSize = $_FILES['gambar_file']['size'];
            $ext = strtolower(pathinfo($fileName, PATHINFO_EXTENSION));
            $allowedExt = ['jpg', 'jpeg', 'png', 'webp', 'gif'];

            if (!in_array($ext, $allowedExt, true)) {
                $uploadError = "Format gambar tidak didukung! Gunakan JPG, PNG, WEBP, atau GIF.";
            } elseif ($fileSize > 5 * 1024 * 1024) {
                $uploadError = "Ukuran file maksimal 5 MB.";
            } elseif (@getimagesize($fileTmp) === false) {
                $uploadError = "File yang dipilih bukan gambar yang valid.";
            } else {
                $targetDir = __DIR__ . '/../images/';
                if (!is_dir($targetDir)) {
                    mkdir($targetDir, 0755, true);
                }

                // Buat nama file aman & unik agar tidak menimpa file lama
                $slug = preg_replace('/[^a-z0-9]+/', '-', strtolower(trim($_POST['nama_produk'])));
                $slug = trim($slug, '-') ?: 'produk';
                $namaFileBaru = $slug . '-' . time() . '.' . $ext;
                $targetPath = $targetDir . $namaFileBaru;

                if (move_uploaded_file($fileTmp, $targetPath)) {
                    $gambar = mysqli_real_escape_string($connActive, 'images/' . $namaFileBaru);
                } else {
                    $uploadError = "Gagal menyimpan file gambar ke folder images/.";
                }
            }
        } else {
            $uploadError = "Silakan pilih file foto produk terlebih dahulu.";
        }

        if ($uploadError !== '') {
            $pesanNotif = $uploadError;
            $tipeNotif = "error";
        } else {
            $porsiAktif = isset($_POST['porsi_aktif']) && is_array($_POST['porsi_aktif']) ? $_POST['porsi_aktif'] : [];
            if (count($porsiAktif) === 0) {
                $pesanNotif = "Pilih minimal 1 varian porsi (Slice, Half, atau Whole) untuk produk baru!";
                $tipeNotif = "error";
            } else {
                $sql = "INSERT INTO produk (id_kategori, nama_produk, deskripsi, gambar, status_aktif) 
                        VALUES ($idKategori, '$namaProduk', '$deskripsi', '$gambar', 'Aktif')";
                if (@mysqli_query($connActive, $sql)) {
                    $idBaru = mysqli_insert_id($connActive);
                    $defaultMeta = [
                        'slice' => ['ket' => 'Porsi personal / satuan', 'icon' => '🍰'],
                        'half'  => ['ket' => 'Porsi sedang / 2-3 orang', 'icon' => '📦'],
                        'whole' => ['ket' => 'Paket utuh spesial', 'icon' => '🎂'],
                    ];

                    foreach (['slice', 'half', 'whole'] as $kode) {
                        if (!isset($porsiAktif[$kode])) {
                            continue;
                        }
                        $namaPorsi = mysqli_real_escape_string($connActive, trim($_POST['porsi_nama'][$kode] ?? ucfirst($kode)));
                        $ketPorsi = $defaultMeta[$kode]['ket'];
                        $iconPorsi = $defaultMeta[$kode]['icon'];
                        $hModal = (float) ($_POST['porsi_modal'][$kode] ?? 0);
                        $hJual = (float) ($_POST['porsi_jual'][$kode] ?? 0);
                        $stokPorsi = (int) ($_POST['porsi_stok'][$kode] ?? 0);

                        @mysqli_query(
                            $connActive,
                            "INSERT INTO varian_porsi (id_produk, kode_porsi, nama_porsi, keterangan_porsi, icon_porsi, harga_modal, harga_jual, stok)
                             VALUES ($idBaru, '$kode', '$namaPorsi', '$ketPorsi', '$iconPorsi', $hModal, $hJual, $stokPorsi)"
                        );
                    }
                    $pesanNotif = "Produk baru '$namaProduk' beserta varian porsinya berhasil ditambahkan!";
                } else {
                    $pesanNotif = "Akses ditolak / Gagal menambah produk: " . mysqli_error($connActive);
                    $tipeNotif = "error";
                }
            }
        }
    }

    if ($aksi === 'edit_produk') {
        $idProduk = (int) $_POST['id_produk'];
        $namaProduk = mysqli_real_escape_string($connActive, $_POST['nama_produk']);
        $deskripsi = mysqli_real_escape_string($connActive, $_POST['deskripsi']);
        $statusAktif = mysqli_real_escape_string($connActive, $_POST['status_aktif']);

        $sql = "UPDATE produk SET nama_produk = '$namaProduk', deskripsi = '$deskripsi', status_aktif = '$statusAktif' WHERE id_produk = $idProduk";
        if (@mysqli_query($connActive, $sql)) {
            $pesanNotif = "Produk #$idProduk berhasil diperbarui!";
        } else {
            $pesanNotif = "Akses ditolak / Gagal edit produk: " . mysqli_error($connActive);
            $tipeNotif = "error";
        }
    }

    if ($aksi === 'hapus_produk') {
        $idProduk = (int) $_POST['id_produk'];
        @mysqli_query($connActive, "DELETE FROM varian_porsi WHERE id_produk = $idProduk");
        if (@mysqli_query($connActive, "DELETE FROM produk WHERE id_produk = $idProduk")) {
            $pesanNotif = "Produk berhasil dihapus dari database!";
        } else {
            $pesanNotif = "Akses ditolak / Gagal menghapus produk: " . mysqli_error($connActive);
            $tipeNotif = "error";
        }
    }

    // --- UPDATE VARIAN & STATUS PESANAN ---
    if ($aksi === 'update_varian') {
        $idVarian = (int) $_POST['id_varian'];
        $hargaModal = (float) $_POST['harga_modal'];
        $hargaJual = (float) $_POST['harga_jual'];
        $stok = (int) $_POST['stok'];

        $sql = "UPDATE varian_porsi SET harga_modal = $hargaModal, harga_jual = $hargaJual, stok = $stok WHERE id_varian = $idVarian";
        if (@mysqli_query($connActive, $sql)) {
            $pesanNotif = "Harga & stok varian ID #$idVarian berhasil diperbarui!";
        } else {
            $pesanNotif = "Akses ditolak oleh MySQL: " . mysqli_error($connActive);
            $tipeNotif = "error";
        }
    }

    if ($aksi === 'update_status_pesanan') {
        $idPesanan = (int) $_POST['id_pesanan'];
        $statusBaru = mysqli_real_escape_string($connActive, $_POST['status_pesanan']);
        if (@mysqli_query($connActive, "UPDATE pesanan SET status_pesanan = '$statusBaru' WHERE id_pesanan = $idPesanan")) {
            $pesanNotif = "Status pesanan #$idPesanan diubah menjadi '$statusBaru'.";
        } else {
            $pesanNotif = "Akses ditolak: " . mysqli_error($connActive);
            $tipeNotif = "error";
        }
    }

    // --- CRUD VOUCHER PROMO DENGAN TENGGAT WAKTU ---
    if ($aksi === 'tambah_voucher') {
        $kodeVoucher = strtoupper(trim(mysqli_real_escape_string($connActive, $_POST['kode_voucher'])));
        $judulPromo = mysqli_real_escape_string($connActive, $_POST['judul_promo']);
        $badgeTeks = mysqli_real_escape_string($connActive, $_POST['badge_teks']);
        $badgeClass = mysqli_real_escape_string($connActive, $_POST['badge_class']);
        $iconPromo = mysqli_real_escape_string($connActive, $_POST['icon_promo']);
        $deskripsiPromo = mysqli_real_escape_string($connActive, $_POST['deskripsi_promo']);
        $tipePotongan = mysqli_real_escape_string($connActive, $_POST['tipe_potongan']);
        $nilaiPotongan = (float) $_POST['nilai_potongan'];
        $minBelanja = (float) $_POST['min_belanja'];
        $kuota = (int) $_POST['kuota'];
        $tglMulai = mysqli_real_escape_string($connActive, $_POST['tgl_mulai']);
        $tglBerakhir = mysqli_real_escape_string($connActive, $_POST['tgl_berakhir']);

        $sql = "INSERT INTO voucher_promo 
                (kode_voucher, judul_promo, badge_teks, badge_class, icon_promo, deskripsi_promo, tipe_potongan, nilai_potongan, min_belanja, kuota, tgl_mulai, tgl_berakhir, status_voucher)
                VALUES 
                ('$kodeVoucher', '$judulPromo', '$badgeTeks', '$badgeClass', '$iconPromo', '$deskripsiPromo', '$tipePotongan', $nilaiPotongan, $minBelanja, $kuota, '$tglMulai', '$tglBerakhir', 'Aktif')";
        if (@mysqli_query($connActive, $sql)) {
            $pesanNotif = "Voucher baru '$kodeVoucher' (Berlaku: $tglMulai s/d $tglBerakhir) berhasil ditambahkan!";
        } else {
            $pesanNotif = "Gagal menambah voucher: " . mysqli_error($connActive);
            $tipeNotif = "error";
        }
    }

    if ($aksi === 'update_voucher') {
        $idVoucher = (int) $_POST['id_voucher'];
        $kodeVoucher = strtoupper(trim(mysqli_real_escape_string($connActive, $_POST['kode_voucher'])));
        $judulPromo = mysqli_real_escape_string($connActive, $_POST['judul_promo']);
        $tipePotongan = mysqli_real_escape_string($connActive, $_POST['tipe_potongan']);
        $nilaiPotongan = (float) $_POST['nilai_potongan'];
        $minBelanja = (float) $_POST['min_belanja'];
        $kuota = (int) $_POST['kuota'];
        $tglMulai = mysqli_real_escape_string($connActive, $_POST['tgl_mulai']);
        $tglBerakhir = mysqli_real_escape_string($connActive, $_POST['tgl_berakhir']);
        $statusVoucher = mysqli_real_escape_string($connActive, $_POST['status_voucher']);

        $sql = "UPDATE voucher_promo 
                SET kode_voucher = '$kodeVoucher', judul_promo = '$judulPromo', tipe_potongan = '$tipePotongan',
                    nilai_potongan = $nilaiPotongan, min_belanja = $minBelanja, kuota = $kuota,
                    tgl_mulai = '$tglMulai', tgl_berakhir = '$tglBerakhir', status_voucher = '$statusVoucher'
                WHERE id_voucher = $idVoucher";
        if (@mysqli_query($connActive, $sql)) {
            $pesanNotif = "Data & tenggat waktu voucher '$kodeVoucher' berhasil diperbarui!";
        } else {
            $pesanNotif = "Akses ditolak / Gagal update voucher: " . mysqli_error($connActive);
            $tipeNotif = "error";
        }
    }

    if ($aksi === 'hapus_voucher') {
        $idVoucher = (int) $_POST['id_voucher'];
        // Lepaskan referensi di tabel pesanan dulu jika pernah dipakai agar tidak terhalang FK
        @mysqli_query($connActive, "UPDATE pesanan SET id_voucher = NULL WHERE id_voucher = $idVoucher");
        if (@mysqli_query($connActive, "DELETE FROM voucher_promo WHERE id_voucher = $idVoucher")) {
            $pesanNotif = "Voucher berhasil dihapus dari database!";
        } else {
            $pesanNotif = "Gagal menghapus voucher: " . mysqli_error($connActive);
            $tipeNotif = "error";
        }
    }
}

// PENGAMBILAN DATA STATISTIK & TABEL
$qKpiPesanan = @mysqli_query($connActive, "SELECT COUNT(*) AS total_pesanan, COALESCE(SUM(CASE WHEN status_pesanan != 'Dibatalkan' THEN total_bayar ELSE 0 END), 0) AS total_pendapatan, COALESCE(SUM(CASE WHEN status_pesanan IN ('Menunggu Konfirmasi', 'Diproses Dapur', 'Siap Dikirim/Diambil') THEN 1 ELSE 0 END), 0) AS antrean_aktif FROM pesanan");
$kpiPesanan = $qKpiPesanan ? mysqli_fetch_assoc($qKpiPesanan) : ['total_pesanan' => 0, 'total_pendapatan' => 0, 'antrean_aktif' => 0];

$qKpiStok = @mysqli_query($connActive, "SELECT COUNT(*) AS total_sku, COALESCE(SUM(stok), 0) AS total_stok FROM varian_porsi");
$kpiStok = $qKpiStok ? mysqli_fetch_assoc($qKpiStok) : ['total_sku' => 0, 'total_stok' => 0];

$qKpiPelanggan = @mysqli_query($connActive, "SELECT COUNT(*) AS total_pelanggan FROM pelanggan");
$kpiPelanggan = $qKpiPelanggan ? mysqli_fetch_assoc($qKpiPelanggan) : ['total_pelanggan' => 0];

// Data khusus Grafik & Ringkasan (Menu Utama)
$dataOmzetChart = [];
$maxOmzetChart = 1;
$qRingkasanOmzet = @mysqli_query($connActive, "SELECT * FROM v_omzet_kategori ORDER BY total_omzet DESC");
if ($qRingkasanOmzet) {
    while ($r = mysqli_fetch_assoc($qRingkasanOmzet)) {
        $dataOmzetChart[] = $r;
        if ((float) $r['total_omzet'] > $maxOmzetChart) {
            $maxOmzetChart = (float) $r['total_omzet'];
        }
    }
}

$dataBayarChart = [];
$totalTransaksiBayar = 0;
$qRingkasanBayar = @mysqli_query($connActive, "SELECT metode_bayar, COUNT(*) AS jumlah_pesanan, ROUND(SUM(total_bayar), 0) AS total_pendapatan FROM pesanan WHERE status_pesanan != 'Dibatalkan' GROUP BY metode_bayar ORDER BY total_pendapatan DESC");
if ($qRingkasanBayar) {
    while ($r = mysqli_fetch_assoc($qRingkasanBayar)) {
        $dataBayarChart[] = $r;
        $totalTransaksiBayar += (int) $r['jumlah_pesanan'];
    }
}

$dataStatusChart = [];
$totalStatusOrder = 0;
$qRingkasanStatus = @mysqli_query($connActive, "SELECT status_pesanan, COUNT(*) AS jumlah FROM pesanan GROUP BY status_pesanan ORDER BY jumlah DESC");
if ($qRingkasanStatus) {
    while ($r = mysqli_fetch_assoc($qRingkasanStatus)) {
        $dataStatusChart[] = $r;
        $totalStatusOrder += (int) $r['jumlah'];
    }
}

$qStokMenipis = @mysqli_query($connActive, "SELECT id_varian, nama_produk, kode_porsi, stok FROM v_katalog_lengkap WHERE stok <= 15 ORDER BY stok ASC, id_varian ASC LIMIT 6");

$qKatalog = @mysqli_query($connActive, "SELECT * FROM v_katalog_lengkap ORDER BY id_produk ASC, id_varian ASC");
$qProdukAdmin = @mysqli_query($connActive, "SELECT p.*, k.nama_kategori FROM produk p JOIN kategori k ON p.id_kategori = k.id_kategori ORDER BY p.id_produk DESC");
$qKategori = @mysqli_query($connActive, "SELECT * FROM kategori");
$qAntrean = @mysqli_query($connActive, "SELECT * FROM v_antrean_dapur ORDER BY tanggal_kirim ASC, id_pesanan DESC");
$qOmzetKat = @mysqli_query($connActive, "SELECT * FROM v_omzet_kategori ORDER BY total_omzet DESC");
$qMetodeBayar = @mysqli_query($connActive, "SELECT metode_bayar, COUNT(*) AS jumlah_pesanan, ROUND(SUM(diskon_voucher), 0) AS total_diskon, ROUND(SUM(total_bayar), 0) AS total_pendapatan FROM pesanan WHERE status_pesanan != 'Dibatalkan' GROUP BY metode_bayar ORDER BY total_pendapatan DESC");

// Query JOIN Multi Add-on (Tabel Baru detail_pesanan_addon)
$qCustomJoin = @mysqli_query($connActive, "
    SELECT 
        ps.no_order, 
        ps.tanggal_kirim, 
        COALESCE(pl.nama_pelanggan, 'Walk-in Guest') AS nama_pelanggan, 
        pr.nama_produk, 
        vp.nama_porsi, 
        COALESCE(GROUP_CONCAT(DISTINCT ad.nama_addon SEPARATOR ' + '), 'Tanpa Add-on') AS nama_addon, 
        dp.tulisan_kue, 
        dp.qty, 
        ROUND(dp.subtotal_item, 0) AS subtotal_item 
    FROM detail_pesanan dp 
    INNER JOIN pesanan ps ON dp.id_pesanan = ps.id_pesanan 
    LEFT JOIN pelanggan pl ON ps.id_pelanggan = pl.id_pelanggan 
    INNER JOIN varian_porsi vp ON dp.id_varian = vp.id_varian 
    INNER JOIN produk pr ON vp.id_produk = pr.id_produk 
    LEFT JOIN detail_pesanan_addon dpa ON dp.id_detail = dpa.id_detail
    LEFT JOIN addon_kue ad ON dpa.id_addon = ad.id_addon 
    WHERE dp.tulisan_kue IS NOT NULL 
    GROUP BY 
        dp.id_detail, ps.no_order, ps.tanggal_kirim, pl.nama_pelanggan, 
        pr.nama_produk, vp.nama_porsi, dp.tulisan_kue, dp.qty, dp.subtotal_item
    ORDER BY COUNT(DISTINCT dpa.id_addon) DESC, ps.id_pesanan DESC
");

// Query JOIN ke-3 (Tambahan Masukan Dosen: Evaluasi Penggunaan Voucher Pelanggan)
$qJoinVoucher = @mysqli_query($connActive, "
    SELECT 
        ps.no_order,
        ps.tanggal_kirim,
        pl.nama_pelanggan,
        pl.no_telepon,
        vc.kode_voucher,
        vc.judul_promo,
        vc.tgl_mulai,
        vc.tgl_berakhir,
        ROUND(ps.diskon_voucher, 0) AS diskon_voucher,
        ROUND(ps.total_bayar, 0) AS total_bayar
    FROM pesanan ps
    INNER JOIN pelanggan pl ON ps.id_pelanggan = pl.id_pelanggan
    INNER JOIN voucher_promo vc ON ps.id_voucher = vc.id_voucher
    WHERE ps.status_pesanan != 'Dibatalkan'
    ORDER BY ps.id_pesanan DESC
");

$qSemuaPesanan = @mysqli_query($connActive, "SELECT ps.*, COALESCE(pl.nama_pelanggan, 'Walk-in Guest') AS nama_pembeli FROM pesanan ps LEFT JOIN pelanggan pl ON ps.id_pelanggan = pl.id_pelanggan ORDER BY ps.id_pesanan DESC");

// Ambil Voucher beserta Status Otomatis Berdasarkan Tenggat Waktu (CURDATE)
$qVoucher = @mysqli_query($connActive, "
    SELECT *,
        CASE 
            WHEN status_voucher = 'Nonaktif' THEN 'Nonaktif Manual'
            WHEN kuota <= 0 THEN 'Kuota Habis'
            WHEN CURDATE() < tgl_mulai THEN 'Belum Mulai'
            WHEN CURDATE() > tgl_berakhir THEN 'Kedaluwarsa (Expired)'
            ELSE 'Aktif Berjalan'
        END AS status_otomatis
    FROM voucher_promo 
    ORDER BY id_voucher ASC
");

function rupiah($angka)
{
    return 'Rp ' . number_format((float) $angka, 0, ',', '.');
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin - Dapur Manis</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="style.css?v=6">
</head>
<body>

    <!-- BACKDROP UNTUK RESPONSIVE MOBILE -->
    <div class="sidebar-backdrop" id="sidebarBackdrop"></div>

    <!-- SIDEBAR NAVIGATION -->
    <aside id="sidebar">
        <div class="sidebar-brand">
            <div class="brand-info">
                <h2>
                    <img src="../assets/images/logo_dapurmanis.png" alt="Logo Dapur Manis" class="brand-logo-img">
                    <span class="brand-text">Dapur Manis</span>
                </h2>
            </div>
            <button type="button" id="sidebarCollapseBtn" class="sidebar-toggle-btn" title="Tutup / Lebarkan Sidebar">
                <i class="fa-solid fa-angles-left"></i>
            </button>
        </div>

        <div class="sidebar-menu">
            <div class="menu-label">Menu Utama</div>
            <button class="nav-link aktif" data-tooltip="Ringkasan & Grafik" onclick="gantiTab('panel-ringkasan', this)">
                <span class="nav-icon"><i class="fa-solid fa-chart-line"></i></span>
                <span class="nav-text">Ringkasan & Grafik</span>
            </button>
            <button class="nav-link" data-tooltip="Katalog & Harga" onclick="gantiTab('panel-katalog', this)">
                <span class="nav-icon"><i class="fa-solid fa-boxes-stacked"></i></span>
                <span class="nav-text">Katalog & Harga</span>
            </button>
            <button class="nav-link" data-tooltip="Kelola Produk (CRUD)" onclick="gantiTab('panel-produk', this)">
                <span class="nav-icon"><i class="fa-solid fa-layer-group"></i></span>
                <span class="nav-text">Kelola Produk</span>
            </button>
            <button class="nav-link" data-tooltip="Antrean Dapur & Pesanan" onclick="gantiTab('panel-dapur', this)">
                <span class="nav-icon"><i class="fa-solid fa-utensils"></i></span>
                <span class="nav-text">Antrean Dapur & Pesanan</span>
            </button>
            <button class="nav-link" data-tooltip="Voucher & Promo" onclick="gantiTab('panel-voucher', this)">
                <span class="nav-icon"><i class="fa-solid fa-ticket"></i></span>
                <span class="nav-text">Voucher & Tenggat Waktu</span>
            </button>

            <div class="menu-label" style="margin-top: 14px;">Analitik & Query UAS</div>
            <button class="nav-link" data-tooltip="Laporan Omzet" onclick="gantiTab('panel-analitik', this)">
                <span class="nav-icon"><i class="fa-solid fa-chart-pie"></i></span>
                <span class="nav-text">Laporan Omzet & View Agregat</span>
            </button>
            <button class="nav-link" data-tooltip="Multi-Table JOIN" onclick="gantiTab('panel-join', this)">
                <span class="nav-icon"><i class="fa-solid fa-network-wired"></i></span>
                <span class="nav-text">Multi-Table JOIN (3 Query)</span>
            </button>
        </div>

        <div class="sidebar-footer">
            <a href="index.php?logout=true" class="btn-storefront" data-tooltip="Logout" style="background:#fef2f2; color:#991b1b; margin-bottom:8px;">
                <i class="fa-solid fa-right-from-bracket"></i> <span class="btn-text">Logout (Keluar)</span>
            </a>
            <a href="../index.html" class="btn-storefront" data-tooltip="Web Storefront">
                <i class="fa-solid fa-store"></i> <span class="btn-text">Buka Web Storefront</span>
            </a>
        </div>
    </aside>

    <!-- MAIN CONTENT -->
    <main>
        <div class="top-header">
            <div class="header-left-wrap">
                <button type="button" class="topbar-toggle-btn" id="topbarToggleBtn" title="Tutup / Lebarkan Sidebar">
                    <i class="fa-solid fa-bars"></i>
                </button>
                <div class="page-title">
                    <h1 id="headerTitle">Ringkasan Penjualan & Grafik</h1>
                    <p id="headerSubtitle">Pantau performa omzet, distribusi pembayaran, status pesanan, dan stok toko.</p>
                </div>
            </div>
            <div class="admin-profile">
                <div class="admin-avatar"><?= substr($_SESSION['username'], 0, 2) ?></div>
                <div class="admin-info">
                    <span><?= htmlspecialchars($_SESSION['role_name']) ?></span>
                    <small>User DB: <?= htmlspecialchars($_SESSION['user_db']) ?></small>
                </div>
            </div>
        </div>

        <?php if ($pesanNotif): ?>
                <div class="alert-box <?= $tipeNotif === 'error' ? 'error' : '' ?>">
                    <span><?= $tipeNotif === 'error' ? '<i class="fa-solid fa-circle-exclamation"></i>' : '<i class="fa-solid fa-circle-check"></i>' ?></span>
                    <?= htmlspecialchars($pesanNotif) ?>
                </div>
        <?php endif; ?>

        <!-- PANEL 0 (UTAMA): RINGKASAN PENJUALAN & GRAFIK -->
        <div id="panel-ringkasan" class="content-panel aktif">
            <!-- KPI STATS CARDS (Modern Minimalist dengan SVG Murni & Subtle Box-Shadow) -->
            <div class="kpi-container">
            <div class="kpi-box">
                <div class="kpi-header-row">
                    <span class="kpi-title">Total Pendapatan</span>
                    <div class="kpi-icon-wrap">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <line x1="12" y1="1" x2="12" y2="23"></line>
                            <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                        </svg>
                    </div>
                </div>
                <div class="kpi-number"><?= rupiah($kpiPesanan['total_pendapatan']) ?></div>
                <div class="kpi-footer">Dari <?= $kpiPesanan['total_pesanan'] ?> transaksi sukses</div>
            </div>
            <div class="kpi-box">
                <div class="kpi-header-row">
                    <span class="kpi-title">Antrean Dapur</span>
                    <div class="kpi-icon-wrap">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M8.5 14.5A2.5 2.5 0 0 0 11 12c0-1.38-.5-2-1-3-1.072-2.143-.224-4.054 2-6 .5 2.5 2 4.9 4 6.5 2 1.6 3 3.5 3 5.5a7 7 0 1 1-14 0c0-1.153.433-2.294 1-3a2.5 2.5 0 0 0 2.5 2.5z"></path>
                        </svg>
                    </div>
                </div>
                <div class="kpi-number"><?= $kpiPesanan['antrean_aktif'] ?> Pesanan</div>
                <div class="kpi-footer">Aktif di View v_antrean_dapur</div>
            </div>
            <div class="kpi-box">
                <div class="kpi-header-row">
                    <span class="kpi-title">Total Varian Kue</span>
                    <div class="kpi-icon-wrap">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M20 21v-8a2 2 0 0 0-2-2H6a2 2 0 0 0-2 2v8"></path>
                            <path d="M4 16s.5-1 2-1 2.5 2 4 2 2.5-2 4-2 2.5 2 4 2 2-1 2-1"></path>
                            <line x1="2" y1="21" x2="22" y2="21"></line>
                            <line x1="7" y1="8" x2="7" y2="10"></line>
                            <line x1="12" y1="8" x2="12" y2="10"></line>
                            <line x1="17" y1="8" x2="17" y2="10"></line>
                            <circle cx="7" cy="4" r="1"></circle>
                            <circle cx="12" cy="4" r="1"></circle>
                            <circle cx="17" cy="4" r="1"></circle>
                        </svg>
                    </div>
                </div>
                <div class="kpi-number"><?= $kpiStok['total_sku'] ?> SKU</div>
                <div class="kpi-footer">Total <?= $kpiStok['total_stok'] ?> porsi tersedia</div>
            </div>
            <div class="kpi-box">
                <div class="kpi-header-row">
                    <span class="kpi-title">Pelanggan Terdaftar</span>
                    <div class="kpi-icon-wrap">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                            <circle cx="9" cy="7" r="4"></circle>
                            <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                            <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                        </svg>
                    </div>
                </div>
                <div class="kpi-number"><?= $kpiPelanggan['total_pelanggan'] ?> Akun</div>
                <div class="kpi-footer">Tersimpan di tabel pelanggan</div>
            </div>
        </div>

            <!-- BARIS GRAFIK UTAMA: OMZET PER KATEGORI & METODE PEMBAYARAN -->
            <div class="grid-2" style="margin-bottom: 28px;">
                <!-- Grafik 1: Bar Chart Omzet per Kategori (CSS Bar Chart Murni) -->
                <div class="card-section" style="margin-bottom: 0;">
                    <div class="card-header-flex">
                        <div>
                            <h3 class="card-title">Grafik Omzet per Kategori</h3>
                            <p class="card-subtitle">Perbandingan pendapatan dari View <code>v_omzet_kategori</code>.</p>
                        </div>
                        <span class="badge-tag">Penjualan</span>
                    </div>
                    <div class="chart-bar-list">
                        <?php foreach ($dataOmzetChart as $omz):
                            $persen = $maxOmzetChart > 0 ? round(((float) $omz['total_omzet'] / $maxOmzetChart) * 100, 1) : 0;
                            ?>
                            <div class="chart-bar-item">
                                <div class="chart-bar-meta">
                                    <span class="chart-bar-label"><?= htmlspecialchars($omz['nama_kategori']) ?></span>
                                    <span class="chart-bar-val"><?= rupiah($omz['total_omzet']) ?> <small>(<?= (int) $omz['total_item_terjual'] ?> pcs)</small></span>
                                </div>
                                <div class="chart-bar-track">
                                    <div class="chart-bar-fill" style="width: <?= $persen ?>%;"></div>
                                </div>
                            </div>
                        <?php endforeach; ?>
                        <?php if (empty($dataOmzetChart)): ?>
                            <p style="color:var(--text-muted); font-size:13px;">Belum ada data penjualan.</p>
                        <?php endif; ?>
                    </div>
                </div>

                <!-- Grafik 2: SVG Donut Chart Metode Pembayaran (Tanpa Library Eksternal) -->
                <div class="card-section" style="margin-bottom: 0;">
                    <div class="card-header-flex">
                        <div>
                            <h3 class="card-title">Distribusi Metode Pembayaran</h3>
                            <p class="card-subtitle">Proporsi transaksi sukses berdasarkan cara bayar.</p>
                        </div>
                        <span class="badge-tag"><?= $totalTransaksiBayar ?> Transaksi</span>
                    </div>
                    <?php
                    $warnaDonut = ['#742835', '#b25e24', '#15803d', '#0369a1', '#9f1239'];
                    $keliling = 2 * M_PI * 52; // r = 52 -> ~326.73
                    $offsetAkumulasi = 0;
                    ?>
                    <div class="donut-wrap">
                        <div class="donut-svg-box">
                            <svg width="144" height="144" viewBox="0 0 144 144">
                                <circle cx="72" cy="72" r="52" fill="none" stroke="#f4eae3" stroke-width="20"></circle>
                                <?php foreach ($dataBayarChart as $idx => $byr):
                                    $porsi = $totalTransaksiBayar > 0 ? ((int) $byr['jumlah_pesanan'] / $totalTransaksiBayar) : 0;
                                    $panjangBusur = $porsi * $keliling;
                                    $warna = $warnaDonut[$idx % count($warnaDonut)];
                                    ?>
                                    <circle cx="72" cy="72" r="52" fill="none"
                                            stroke="<?= $warna ?>"
                                            stroke-width="20"
                                            stroke-dasharray="<?= round($panjangBusur, 2) ?> <?= round($keliling, 2) ?>"
                                            stroke-dashoffset="-<?= round($offsetAkumulasi, 2) ?>"
                                            transform="rotate(-90 72 72)"></circle>
                                    <?php $offsetAkumulasi += $panjangBusur; endforeach; ?>
                            </svg>
                            <div class="donut-center-text">
                                <strong><?= $totalTransaksiBayar ?></strong>
                                <span>Order</span>
                            </div>
                        </div>
                        <div class="donut-legend">
                            <?php foreach ($dataBayarChart as $idx => $byr):
                                $warna = $warnaDonut[$idx % count($warnaDonut)];
                                $pct = $totalTransaksiBayar > 0 ? round(((int) $byr['jumlah_pesanan'] / $totalTransaksiBayar) * 100, 1) : 0;
                                ?>
                                <div class="donut-legend-item">
                                    <span class="donut-dot" style="background: <?= $warna ?>;"></span>
                                    <div class="donut-legend-info">
                                        <strong><?= htmlspecialchars($byr['metode_bayar']) ?></strong>
                                        <small><?= (int) $byr['jumlah_pesanan'] ?>x (<?= $pct ?>%) • <?= rupiah($byr['total_pendapatan']) ?></small>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    </div>
                </div>
            </div>

            <!-- BARIS RINGKASAN KEDUA: STATUS PESANAN & STOK MENIPIS -->
            <div class="grid-2">
                <div class="card-section" style="margin-bottom: 0;">
                    <div class="card-header-flex">
                        <div>
                            <h3 class="card-title">Ringkasan Status Pesanan</h3>
                            <p class="card-subtitle">Distribusi seluruh pesanan masuk di sistem.</p>
                        </div>
                        <span class="badge-tag"><?= $totalStatusOrder ?> Total</span>
                    </div>
                    <div class="chart-bar-list">
                        <?php foreach ($dataStatusChart as $st):
                            $pctSt = $totalStatusOrder > 0 ? round(((int) $st['jumlah'] / $totalStatusOrder) * 100, 1) : 0;
                            ?>
                            <div class="chart-bar-item">
                                <div class="chart-bar-meta">
                                    <span class="chart-bar-label"><?= htmlspecialchars($st['status_pesanan']) ?></span>
                                    <span class="chart-bar-val"><?= (int) $st['jumlah'] ?> pesanan <small>(<?= $pctSt ?>%)</small></span>
                                </div>
                                <div class="chart-bar-track">
                                    <div class="chart-bar-fill fill-accent" style="width: <?= $pctSt ?>%;"></div>
                                </div>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </div>

                <div class="card-section" style="margin-bottom: 0;">
                    <div class="card-header-flex">
                        <div>
                            <h3 class="card-title">Peringatan Stok Menipis (&le; 15)</h3>
                            <p class="card-subtitle">Varian kue yang perlu segera diproduksi ulang.</p>
                        </div>
                        <button type="button" class="btn-ghost-save" onclick="gantiTab('panel-katalog', document.querySelectorAll('.nav-link')[1])">
                            Atur di Katalog &rarr;
                        </button>
                    </div>
                    <div class="low-stock-list">
                        <?php if ($qStokMenipis && mysqli_num_rows($qStokMenipis) > 0):
                            while ($sm = mysqli_fetch_assoc($qStokMenipis)): ?>
                                <div class="low-stock-item">
                                    <div>
                                        <strong><?= htmlspecialchars($sm['nama_produk']) ?></strong>
                                        <span class="pill-badge pill-<?= htmlspecialchars($sm['kode_porsi']) ?>" style="margin-left:8px;"><?= strtoupper($sm['kode_porsi']) ?></span>
                                    </div>
                                    <span class="pill-badge <?= ((int) $sm['stok'] <= 5) ? 'pill-slice' : 'pill-whole' ?>">
                                        Sisa <?= (int) $sm['stok'] ?> pcs
                                    </span>
                                </div>
                            <?php endwhile; else: ?>
                            <p style="color:var(--green); font-size:13px; font-weight:600;">Semua stok varian aman (&gt; 15 porsi).</p>
                        <?php endif; ?>
                    </div>
                </div>
            </div>
        </div>

        <!-- PANEL 1: KATALOG & HARGA (Menu Tersendiri di Sidebar) -->
        <div id="panel-katalog" class="content-panel">
            <div class="card-section">
                <div class="card-header-flex">
                    <div>
                        <h3 class="card-title">Tabel Varian Porsi & Harga Produk</h3>
                        <p class="card-subtitle">Mengambil data dari View <code>v_katalog_lengkap</code>.</p>
                    </div>
                    <span class="badge-tag">Soal 6: View JOIN</span>
                </div>
                <div class="table-toolbar" data-for="tbl-katalog">
                    <div class="toolbar-search">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" class="tbl-search" placeholder="Cari produk, kategori, atau porsi...">
                    </div>
                    <div class="toolbar-filters">
                        <select class="tbl-filter select-box" data-col="1">
                            <option value="">Semua Kategori</option>
                            <option value="Pastry & Croissant">Pastry & Croissant</option>
                            <option value="Donat Artisan">Donat Artisan</option>
                            <option value="Kue Tart & Cheesecake">Kue Tart & Cheesecake</option>
                            <option value="Dessert Box & Cookies">Dessert Box & Cookies</option>
                        </select>
                        <select class="tbl-filter select-box" data-col="3">
                            <option value="">Semua Porsi</option>
                            <option value="SLICE">SLICE</option>
                            <option value="HALF">HALF</option>
                            <option value="WHOLE">WHOLE</option>
                        </select>
                        <select class="tbl-per-page select-box">
                            <option value="10" selected>10 / hal</option>
                            <option value="25">25 / hal</option>
                            <option value="50">50 / hal</option>
                            <option value="100">100 / hal</option>
                        </select>
                    </div>
                </div>
                <div class="table-container">
                    <table id="tbl-katalog" data-paginated="true">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Kategori</th>
                                <th>Nama Produk</th>
                                <th>Porsi</th>
                                <th>Modal (Rp)</th>
                                <th>Harga Jual (Rp)</th>
                                <th>Margin Laba</th>
                                <th>Stok</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($qKatalog):
                                while ($row = mysqli_fetch_assoc($qKatalog)): ?>
                                        <tr>
                                            <form method="POST" action="index.php">
                                                <input type="hidden" name="aksi" value="update_varian">
                                                <input type="hidden" name="id_varian" value="<?= $row['id_varian'] ?>">
                                                <td><strong>#<?= $row['id_varian'] ?></strong></td>
                                                <td><?= htmlspecialchars($row['nama_kategori']) ?></td>
                                                <td><strong><?= htmlspecialchars($row['nama_produk']) ?></strong></td>
                                                <td><span class="pill-badge pill-<?= htmlspecialchars($row['kode_porsi']) ?>"><?= strtoupper($row['kode_porsi']) ?></span></td>
                                                <td><input type="number" name="harga_modal" class="input-num" value="<?= round($row['harga_modal'], 0) ?>" <?= ($_SESSION['user_db'] === 'kasir_dapur') ? 'readonly' : 'required' ?>></td>
                                                <td><input type="number" name="harga_jual" class="input-num" value="<?= round($row['harga_jual'], 0) ?>" <?= ($_SESSION['user_db'] === 'kasir_dapur') ? 'readonly' : 'required' ?>></td>
                                                <td><span class="pill-badge pill-green">+ <?= rupiah($row['margin_keuntungan']) ?></span></td>
                                                <td><input type="number" name="stok" class="input-num stok" value="<?= (int) $row['stok'] ?>" required></td>
                                                <td>
                                                    <?php if ($_SESSION['user_db'] !== 'kasir_dapur'): ?>
                                                            <button type="submit" class="btn-ghost-save"><i class="fa-solid fa-floppy-disk"></i> Simpan</button>
                                                    <?php else: ?>
                                                            <small style="color:var(--text-muted)">Hanya Lihat</small>
                                                    <?php endif; ?>
                                                </td>
                                            </form>
                                        </tr>
                                <?php endwhile; endif; ?>
                        </tbody>
                    </table>
                </div>
                <div class="table-pagination" data-for="tbl-katalog"></div>
            </div>
        </div>

        <!-- PANEL 2: KELOLA PRODUK (CRUD) -->
        <div id="panel-produk" class="content-panel">
            <?php if ($_SESSION['user_db'] === 'admin_dapur'): ?>
                    <div class="card-section" style="margin-bottom: 28px;">
                        <div class="card-header-flex">
                            <div>
                                <h3 class="card-title"><i class="fa-solid fa-circle-plus" style="color:var(--accent); margin-right:8px;"></i>Tambah Menu / Produk Baru</h3>
                                <p class="card-subtitle">Daftarkan menu kue baru ke database.</p>
                            </div>
                        </div>
                        <form method="POST" action="index.php" enctype="multipart/form-data">
                            <input type="hidden" name="aksi" value="tambah_produk">
                            <div style="display:grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 14px; align-items:end;">
                                <div>
                                    <label style="font-size:12px; font-weight:700;">Kategori</label>
                                    <select name="id_kategori" class="select-box" style="width:100%; margin-top:4px;" required>
                                        <?php if ($qKategori):
                                            while ($kat = mysqli_fetch_assoc($qKategori)): ?>
                                                    <option value="<?= $kat['id_kategori'] ?>"><?= $kat['nama_kategori'] ?></option>
                                            <?php endwhile; endif; ?>
                                    </select>
                                </div>
                                <div>
                                    <label style="font-size:12px; font-weight:700;">Nama Produk</label>
                                    <input type="text" name="nama_produk" class="input-num" style="width:100%; margin-top:4px;" placeholder="Cth: Korean Salt Bread" required>
                                </div>
                                <div>
                                    <label style="font-size:12px; font-weight:700;">Deskripsi Singkat</label>
                                    <input type="text" name="deskripsi" class="input-num" style="width:100%; margin-top:4px;" placeholder="Deskripsi kue..." required>
                                </div>
                                <div>
                                    <label style="font-size:12px; font-weight:700;">Foto Produk (JPG/PNG/WEBP)</label>
                                    <input type="file" name="gambar_file" class="input-file-custom" accept="image/jpeg,image/png,image/webp,image/gif" style="margin-top:4px;" required>
                                </div>
                            </div>

                            <!-- Pengaturan Porsi & Harga Awal -->
                            <div class="porsi-setup-box">
                                <div class="porsi-setup-header">
                                    <span>Pilihan Varian Porsi & Harga Awal</span>
                                    <small>Centang porsi yang ingin dijual untuk produk ini</small>
                                </div>
                                <div class="porsi-setup-grid">
                                    <div class="porsi-setup-row">
                                        <label class="porsi-check-label">
                                            <input type="checkbox" name="porsi_aktif[slice]" value="1" checked>
                                            <span class="pill-badge pill-slice">SLICE</span>
                                        </label>
                                        <input type="text" name="porsi_nama[slice]" class="input-num" style="width:100%;" value="Per Slice / 1 Pcs Satuan" placeholder="Nama porsi">
                                        <input type="number" name="porsi_modal[slice]" class="input-num" style="width:100%;" value="15000" placeholder="Modal (Rp)" min="0">
                                        <input type="number" name="porsi_jual[slice]" class="input-num" style="width:100%;" value="25000" placeholder="Jual (Rp)" min="0">
                                        <input type="number" name="porsi_stok[slice]" class="input-num stok" style="width:100%;" value="25" placeholder="Stok" min="0">
                                    </div>
                                    <div class="porsi-setup-row">
                                        <label class="porsi-check-label">
                                            <input type="checkbox" name="porsi_aktif[half]" value="1">
                                            <span class="pill-badge pill-half">HALF</span>
                                        </label>
                                        <input type="text" name="porsi_nama[half]" class="input-num" style="width:100%;" value="1/2 Porsi / Box Sedang" placeholder="Nama porsi">
                                        <input type="number" name="porsi_modal[half]" class="input-num" style="width:100%;" value="38000" placeholder="Modal (Rp)" min="0">
                                        <input type="number" name="porsi_jual[half]" class="input-num" style="width:100%;" value="60000" placeholder="Jual (Rp)" min="0">
                                        <input type="number" name="porsi_stok[half]" class="input-num stok" style="width:100%;" value="15" placeholder="Stok" min="0">
                                    </div>
                                    <div class="porsi-setup-row">
                                        <label class="porsi-check-label">
                                            <input type="checkbox" name="porsi_aktif[whole]" value="1">
                                            <span class="pill-badge pill-whole">WHOLE</span>
                                        </label>
                                        <input type="text" name="porsi_nama[whole]" class="input-num" style="width:100%;" value="1 Porsi Utuh / 1 Kotak" placeholder="Nama porsi">
                                        <input type="number" name="porsi_modal[whole]" class="input-num" style="width:100%;" value="75000" placeholder="Modal (Rp)" min="0">
                                        <input type="number" name="porsi_jual[whole]" class="input-num" style="width:100%;" value="125000" placeholder="Jual (Rp)" min="0">
                                        <input type="number" name="porsi_stok[whole]" class="input-num stok" style="width:100%;" value="10" placeholder="Stok" min="0">
                                    </div>
                                </div>
                            </div>

                            <div style="margin-top: 16px; display: flex; justify-content: flex-end;">
                                <button type="submit" class="btn-action" style="padding:10px 22px;"><i class="fa-solid fa-plus"></i> Tambah Menu & Simpan Porsi</button>
                            </div>
                        </form>
                    </div>
            <?php endif; ?>

            <div class="card-section">
                <div class="card-header-flex">
                    <div>
                        <h3 class="card-title">Daftar Produk & Edit Menu</h3>
                        <p class="card-subtitle">Ubah nama, deskripsi, atau hapus menu.</p>
                    </div>
                    <span class="badge-tag">Tabel: produk</span>
                </div>
                <div class="table-toolbar" data-for="tbl-produk">
                    <div class="toolbar-search">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" class="tbl-search" placeholder="Cari nama produk atau deskripsi...">
                    </div>
                    <div class="toolbar-filters">
                        <select class="tbl-filter select-box" data-col="1">
                            <option value="">Semua Kategori</option>
                            <option value="Pastry & Croissant">Pastry & Croissant</option>
                            <option value="Donat Artisan">Donat Artisan</option>
                            <option value="Kue Tart & Cheesecake">Kue Tart & Cheesecake</option>
                            <option value="Dessert Box & Cookies">Dessert Box & Cookies</option>
                        </select>
                        <select class="tbl-filter select-box" data-col="4">
                            <option value="">Semua Status</option>
                            <option value="Aktif">Aktif</option>
                            <option value="Nonaktif">Nonaktif</option>
                        </select>
                        <select class="tbl-per-page select-box">
                            <option value="10" selected>10 / hal</option>
                            <option value="25">25 / hal</option>
                            <option value="50">50 / hal</option>
                            <option value="100">100 / hal</option>
                        </select>
                    </div>
                </div>
                <div class="table-container">
                    <table id="tbl-produk" data-paginated="true">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Kategori</th>
                                <th>Nama Produk</th>
                                <th>Deskripsi</th>
                                <th>Status</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($qProdukAdmin):
                                while ($prod = mysqli_fetch_assoc($qProdukAdmin)): ?>
                                        <tr>
                                            <form method="POST" action="index.php">
                                                <input type="hidden" name="aksi" value="edit_produk">
                                                <input type="hidden" name="id_produk" value="<?= $prod['id_produk'] ?>">
                                                <td><strong>#<?= $prod['id_produk'] ?></strong></td>
                                                <td><?= htmlspecialchars($prod['nama_kategori']) ?></td>
                                                <td><input type="text" name="nama_produk" class="input-num" style="width:130px;" value="<?= htmlspecialchars($prod['nama_produk']) ?>" <?= ($_SESSION['user_db'] !== 'admin_dapur') ? 'readonly' : 'required' ?>></td>
                                                <td><input type="text" name="deskripsi" class="input-num" style="width:230px;" value="<?= htmlspecialchars($prod['deskripsi']) ?>" <?= ($_SESSION['user_db'] !== 'admin_dapur') ? 'readonly' : 'required' ?>></td>
                                                <td>
                                                    <select name="status_aktif" class="select-box" <?= ($_SESSION['user_db'] !== 'admin_dapur') ? 'disabled' : '' ?>>
                                                        <option value="Aktif" <?= $prod['status_aktif'] === 'Aktif' ? 'selected' : '' ?>>Aktif</option>
                                                        <option value="Nonaktif" <?= $prod['status_aktif'] === 'Nonaktif' ? 'selected' : '' ?>>Nonaktif</option>
                                                    </select>
                                                </td>
                                                <td>
                                                    <?php if ($_SESSION['user_db'] === 'admin_dapur'): ?>
                                                            <button type="submit" class="btn-action btn-ghost-green"><i class="fa-solid fa-floppy-disk"></i> Simpan</button>
                                                            <button type="submit" name="aksi" value="hapus_produk" class="btn-action" onclick="return confirm('Yakin ingin menghapus produk ini?')"><i class="fa-solid fa-trash-can"></i> Hapus</button>
                                                    <?php else: ?>
                                                            <small style="color:var(--text-muted)">Akses Dibatasi</small>
                                                    <?php endif; ?>
                                                </td>
                                            </form>
                                        </tr>
                                <?php endwhile; endif; ?>
                        </tbody>
                    </table>
                </div>
                <div class="table-pagination" data-for="tbl-produk"></div>
            </div>
        </div>

        <!-- PANEL 3: ANTREAN DAPUR & PESANAN -->
        <div id="panel-dapur" class="content-panel">
            <div class="card-section" style="margin-bottom: 28px;">
                <div class="card-header-flex">
                    <div>
                        <h3 class="card-title">Antrean Produksi Dapur</h3>
                        <p class="card-subtitle">Tampilan staf dapur berbasis View <code>v_antrean_dapur</code>.</p>
                    </div>
                    <span class="badge-tag">View Pembatas Akses</span>
                </div>
                <div class="table-toolbar" data-for="tbl-antrean">
                    <div class="toolbar-search">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" class="tbl-search" placeholder="Cari No. Order atau catatan produksi...">
                    </div>
                    <div class="toolbar-filters">
                        <select class="tbl-filter select-box" data-col="2">
                            <option value="">Semua Layanan</option>
                            <option value="DELIVERY">DELIVERY</option>
                            <option value="PICKUP">PICKUP</option>
                        </select>
                        <select class="tbl-filter select-box" data-col="4">
                            <option value="">Semua Status</option>
                            <option value="Menunggu Konfirmasi">Menunggu Konfirmasi</option>
                            <option value="Diproses Dapur">Diproses Dapur</option>
                            <option value="Siap Dikirim/Diambil">Siap Dikirim/Diambil</option>
                        </select>
                        <select class="tbl-per-page select-box">
                            <option value="10" selected>10 / hal</option>
                            <option value="25">25 / hal</option>
                            <option value="50">50 / hal</option>
                            <option value="100">100 / hal</option>
                        </select>
                    </div>
                </div>
                <div class="table-container">
                    <table id="tbl-antrean" data-paginated="true">
                        <thead>
                            <tr>
                                <th>No. Order</th>
                                <th>Jadwal Kirim</th>
                                <th>Layanan</th>
                                <th>Catatan Produksi</th>
                                <th>Status</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($qAntrean):
                                while ($ant = mysqli_fetch_assoc($qAntrean)): ?>
                                        <tr>
                                            <form method="POST" action="index.php">
                                                <input type="hidden" name="aksi" value="update_status_pesanan">
                                                <input type="hidden" name="id_pesanan" value="<?= $ant['id_pesanan'] ?>">
                                                <td><strong><?= htmlspecialchars($ant['no_order']) ?></strong></td>
                                                <td><?= htmlspecialchars($ant['tanggal_kirim']) ?> (<?= htmlspecialchars($ant['waktu_kirim']) ?>)</td>
                                                <td><?= strtoupper($ant['opsi_pengiriman']) ?></td>
                                                <td><em><?= htmlspecialchars($ant['catatan_pesanan']) ?></em></td>
                                                <td>
                                                    <select name="status_pesanan" class="select-box">
                                                        <?php
                                                        $opsi = ['Menunggu Konfirmasi', 'Diproses Dapur', 'Siap Dikirim/Diambil', 'Selesai', 'Dibatalkan'];
                                                        foreach ($opsi as $st) {
                                                            $sel = ($ant['status_pesanan'] === $st) ? 'selected' : '';
                                                            echo "<option value=\"$st\" $sel>$st</option>";
                                                        }
                                                        ?>
                                                    </select>
                                                </td>
                                                <td><button type="submit" class="btn-action"><i class="fa-solid fa-rotate"></i> Update</button></td>
                                            </form>
                                        </tr>
                                <?php endwhile; endif; ?>
                        </tbody>
                    </table>
                </div>
                <div class="table-pagination" data-for="tbl-antrean"></div>
            </div>

            <div class="card-section">
                <div class="card-header-flex">
                    <div>
                        <h3 class="card-title">Riwayat Transaksi Pesanan Terbaru</h3>
                        <p class="card-subtitle">Pesanan yang masuk secara real-time dari storefront.</p>
                    </div>
                    <span class="badge-tag">Tabel: pesanan</span>
                </div>
                <div class="table-toolbar" data-for="tbl-pesanan">
                    <div class="toolbar-search">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" class="tbl-search" placeholder="Cari No. Order atau nama pemesan...">
                    </div>
                    <div class="toolbar-filters">
                        <select class="tbl-filter select-box" data-col="2">
                            <option value="">Semua Metode Bayar</option>
                            <option value="QRIS">QRIS</option>
                            <option value="Transfer Bank">Transfer Bank</option>
                            <option value="COD">COD</option>
                        </select>
                        <select class="tbl-filter select-box" data-col="7">
                            <option value="">Semua Status</option>
                            <option value="Menunggu Konfirmasi">Menunggu Konfirmasi</option>
                            <option value="Diproses Dapur">Diproses Dapur</option>
                            <option value="Siap Dikirim/Diambil">Siap Dikirim/Diambil</option>
                            <option value="Selesai">Selesai</option>
                            <option value="Dibatalkan">Dibatalkan</option>
                        </select>
                        <select class="tbl-per-page select-box">
                            <option value="10" selected>10 / hal</option>
                            <option value="25">25 / hal</option>
                            <option value="50">50 / hal</option>
                            <option value="100">100 / hal</option>
                        </select>
                    </div>
                </div>
                <div class="table-container">
                    <table id="tbl-pesanan" data-paginated="true">
                        <thead>
                            <tr>
                                <th>No. Order</th>
                                <th>Pemesan</th>
                                <th>Metode Bayar</th>
                                <th>Subtotal</th>
                                <th>Diskon</th>
                                <th>Ongkir</th>
                                <th>Total Bayar</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($qSemuaPesanan):
                                while ($ps = mysqli_fetch_assoc($qSemuaPesanan)):
                                    $jarakTeks = (isset($ps['jarak_km']) && $ps['jarak_km'] !== null && (float)$ps['jarak_km'] > 0)
                                        ? ' <small style="color:var(--text-muted);">(' . number_format((float)$ps['jarak_km'], 1) . ' km)</small>'
                                        : '';
                                    ?>
                                        <tr>
                                            <td><strong><?= htmlspecialchars($ps['no_order']) ?></strong></td>
                                            <td><?= htmlspecialchars($ps['nama_pembeli']) ?></td>
                                            <td><?= htmlspecialchars($ps['metode_bayar']) ?></td>
                                            <td><?= rupiah($ps['subtotal_produk']) ?></td>
                                            <td style="color:var(--green);">- <?= rupiah($ps['diskon_voucher']) ?></td>
                                            <td><?= rupiah($ps['ongkos_kirim']) ?><?= $jarakTeks ?></td>
                                            <td><strong><?= rupiah($ps['total_bayar']) ?></strong></td>
                                            <td><strong><?= htmlspecialchars($ps['status_pesanan']) ?></strong></td>
                                        </tr>
                                <?php endwhile; endif; ?>
                        </tbody>
                    </table>
                </div>
                <div class="table-pagination" data-for="tbl-pesanan"></div>
            </div>
        </div>

        <!-- PANEL 4: KELOLA VOUCHER PROMO & TENGGAT WAKTU OTOMATIS (CRUD) -->
        <div id="panel-voucher" class="content-panel">
            <?php if ($_SESSION['user_db'] === 'admin_dapur'): ?>
                    <div class="card-section" style="margin-bottom: 28px;">
                        <div class="card-header-flex">
                            <div>
                                <h3 class="card-title">➕ Buat Voucher / Promo Baru (Dengan Tenggat Waktu)</h3>
                                <p class="card-subtitle">Voucher otomatis aktif dan nonaktif (expired) mengikuti rentang Tanggal Mulai s/d Tanggal Berakhir.</p>
                            </div>
                            <span class="badge-tag">Auto-Expire System</span>
                        </div>
                        <form method="POST" action="index.php" style="display:grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 12px; align-items:end;">
                            <input type="hidden" name="aksi" value="tambah_voucher">
                            <div>
                                <label style="font-size:11.5px; font-weight:700;">Kode Voucher</label>
                                <input type="text" name="kode_voucher" class="input-num" style="width:100%; margin-top:4px; text-transform:uppercase;" placeholder="Cth: GAJIAN25" required>
                            </div>
                            <div>
                                <label style="font-size:11.5px; font-weight:700;">Judul Promo</label>
                                <input type="text" name="judul_promo" class="input-num" style="width:100%; margin-top:4px;" placeholder="Cth: Promo Gajian Manis" required>
                            </div>
                            <div>
                                <label style="font-size:11.5px; font-weight:700;">Teks Badge & Ikon</label>
                                <div style="display:flex; gap:6px; margin-top:4px; position:relative;">
                                    <input type="hidden" name="icon_promo" id="iconPromoInput" value="🎁">
                                    <button type="button" id="iconPickerBtn" class="icon-picker-btn" title="Klik untuk pilih ikon">🎁</button>
                                    <div id="iconPickerPopover" class="icon-picker-popover">
                                        <button type="button" class="icon-opt aktif" data-icon="🎁" title="Hadiah / Promo">🎁</button>
                                        <button type="button" class="icon-opt" data-icon="🎂" title="Kue Tart">🎂</button>
                                        <button type="button" class="icon-opt" data-icon="🍰" title="Slice Cake">🍰</button>
                                        <button type="button" class="icon-opt" data-icon="🥐" title="Pastry">🥐</button>
                                        <button type="button" class="icon-opt" data-icon="🍩" title="Donat">🍩</button>
                                        <button type="button" class="icon-opt" data-icon="🍪" title="Cookies">🍪</button>
                                        <button type="button" class="icon-opt" data-icon="🚚" title="Gratis Ongkir">🚚</button>
                                        <button type="button" class="icon-opt" data-icon="✨" title="Spesial">✨</button>
                                        <button type="button" class="icon-opt" data-icon="🎀" title="Hampers">🎀</button>
                                        <button type="button" class="icon-opt" data-icon="📦" title="Paket Box">📦</button>
                                    </div>
                                    <input type="text" name="badge_teks" class="input-num" style="width:100%;" placeholder="Diskon 20%" required>
                                </div>
                                <input type="hidden" name="badge_class" value="badge-diskon">
                            </div>
                            <div>
                                <label style="font-size:11.5px; font-weight:700;">Tipe & Nilai Potongan</label>
                                <div style="display:flex; gap:6px; margin-top:4px;">
                                    <select name="tipe_potongan" class="select-box" style="width:95px;">
                                        <option value="persen">Persen (%)</option>
                                        <option value="potongan">Nominal (Rp)</option>
                                        <option value="ongkir">Ongkir</option>
                                    </select>
                                    <input type="number" name="nilai_potongan" class="input-num" style="width:100%;" placeholder="15 / 15000" required>
                                </div>
                            </div>
                            <div>
                                <label style="font-size:11.5px; font-weight:700;">Min. Belanja & Kuota</label>
                                <div style="display:flex; gap:6px; margin-top:4px;">
                                    <input type="number" name="min_belanja" class="input-num" style="width:100%;" value="50000" required>
                                    <input type="number" name="kuota" class="input-num" style="width:70px;" value="50" required>
                                </div>
                            </div>
                            <div>
                                <label style="font-size:11.5px; font-weight:700;">Tanggal Mulai</label>
                                <input type="date" name="tgl_mulai" class="input-num" style="width:100%; margin-top:4px;" value="<?= date('Y-m-d') ?>" required>
                            </div>
                            <div>
                                <label style="font-size:11.5px; font-weight:700;">Tanggal Berakhir</label>
                                <input type="date" name="tgl_berakhir" class="input-num" style="width:100%; margin-top:4px;" value="<?= date('Y-m-d', strtotime('+30 days')) ?>" required>
                            </div>
                            <div style="grid-column: 1 / -1;">
                                <label style="font-size:11.5px; font-weight:700;">Deskripsi Syarat Promo</label>
                                <div style="display:flex; gap:10px; margin-top:4px;">
                                    <input type="text" name="deskripsi_promo" class="input-num" style="width:100%;" placeholder="Potongan spesial untuk semua pembelian kue..." required>
                                    <button type="submit" class="btn-action" style="padding:9px 22px; white-space:nowrap;"><i class="fa-solid fa-plus"></i> Tambah Voucher</button>
                                </div>
                            </div>
                        </form>
                    </div>
            <?php endif; ?>

            <div class="card-section">
                <div class="card-header-flex">
                    <div>
                        <h3 class="card-title">Daftar Voucher Promo & Status Tenggat Waktu</h3>
                        <p class="card-subtitle">Status masa berlaku dihitung otomatis oleh MySQL menggunakan fungsi <code>CURDATE() BETWEEN tgl_mulai AND tgl_berakhir</code>.</p>
                    </div>
                    <span class="badge-tag">Tabel: voucher_promo</span>
                </div>
                <div class="table-toolbar" data-for="tbl-voucher">
                    <div class="toolbar-search">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" class="tbl-search" placeholder="Cari kode atau judul voucher...">
                    </div>
                    <div class="toolbar-filters">
                        <select class="tbl-filter select-box" data-col="7">
                            <option value="">Semua Status</option>
                            <option value="Aktif Berjalan">Aktif Berjalan</option>
                            <option value="Belum Mulai">Belum Mulai</option>
                            <option value="Kedaluwarsa (Expired)">Kedaluwarsa (Expired)</option>
                            <option value="Kuota Habis">Kuota Habis</option>
                            <option value="Nonaktif Manual">Nonaktif Manual</option>
                        </select>
                        <select class="tbl-per-page select-box">
                            <option value="10" selected>10 / hal</option>
                            <option value="25">25 / hal</option>
                            <option value="50">50 / hal</option>
                            <option value="100">100 / hal</option>
                        </select>
                    </div>
                </div>
                <div class="table-container">
                    <table id="tbl-voucher" data-paginated="true">
                        <thead>
                            <tr>
                                <th>Kode</th>
                                <th>Judul Promo</th>
                                <th>Tipe & Nilai</th>
                                <th>Min. Belanja</th>
                                <th>Kuota</th>
                                <th>Tgl Mulai</th>
                                <th>Tgl Berakhir</th>
                                <th>Status Otomatis</th>
                                <th>Aksi Edit / Hapus</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($qVoucher):
                                while ($vc = mysqli_fetch_assoc($qVoucher)):
                                    $stOtomatis = $vc['status_otomatis'];
                                    $badgeStStyle = "background:#dcfce7; color:#166534;"; // Aktif Berjalan
                                    if ($stOtomatis !== 'Aktif Berjalan') {
                                        $badgeStStyle = "background:#fee2e2; color:#991b1b;"; // Expired / Habis / Nonaktif
                                    }
                                    ?>
                                        <tr>
                                            <form method="POST" action="index.php">
                                                <input type="hidden" name="aksi" value="update_voucher">
                                                <input type="hidden" name="id_voucher" value="<?= $vc['id_voucher'] ?>">
                                                <input type="hidden" name="status_voucher" value="<?= $vc['status_voucher'] ?>">
                                                <td>
                                                    <input type="text" name="kode_voucher" class="input-num" style="width:105px; font-weight:700;" value="<?= htmlspecialchars($vc['kode_voucher']) ?>" <?= ($_SESSION['user_db'] !== 'admin_dapur') ? 'readonly' : 'required' ?>>
                                                </td>
                                                <td>
                                                    <input type="text" name="judul_promo" class="input-num" style="width:155px;" value="<?= htmlspecialchars($vc['judul_promo']) ?>" <?= ($_SESSION['user_db'] !== 'admin_dapur') ? 'readonly' : 'required' ?>>
                                                </td>
                                                <td>
                                                    <div style="display:flex; gap:4px;">
                                                        <select name="tipe_potongan" class="select-box" style="padding:6px;" <?= ($_SESSION['user_db'] !== 'admin_dapur') ? 'disabled' : '' ?>>
                                                            <option value="persen" <?= $vc['tipe_potongan'] === 'persen' ? 'selected' : '' ?>>%</option>
                                                            <option value="potongan" <?= $vc['tipe_potongan'] === 'potongan' ? 'selected' : '' ?>>Rp</option>
                                                            <option value="ongkir" <?= $vc['tipe_potongan'] === 'ongkir' ? 'selected' : '' ?>>Ongkir</option>
                                                        </select>
                                                        <input type="number" name="nilai_potongan" class="input-num" style="width:80px;" value="<?= round($vc['nilai_potongan'], 0) ?>">
                                                    </div>
                                                </td>
                                                <td><input type="number" name="min_belanja" class="input-num" style="width:90px;" value="<?= round($vc['min_belanja'], 0) ?>"></td>
                                                <td><input type="number" name="kuota" class="input-num stok" style="width:55px;" value="<?= (int) $vc['kuota'] ?>"></td>
                                                <td><input type="date" name="tgl_mulai" class="input-num" style="width:128px; font-size:12px;" value="<?= $vc['tgl_mulai'] ?>"></td>
                                                <td><input type="date" name="tgl_berakhir" class="input-num" style="width:128px; font-size:12px;" value="<?= $vc['tgl_berakhir'] ?>"></td>
                                                <td>
                                                    <span class="pill-badge" style="<?= $badgeStStyle ?>">
                                                        <i class="fa-solid <?= ($stOtomatis === 'Aktif Berjalan') ? 'fa-circle-check' : 'fa-circle-xmark' ?>" style="margin-right:4px;"></i> <?= htmlspecialchars($stOtomatis) ?>
                                                    </span>
                                                </td>
                                                <td style="white-space:nowrap;">
                                                    <?php if ($_SESSION['user_db'] === 'admin_dapur'): ?>
                                                            <button type="submit" class="btn-action btn-ghost-green"><i class="fa-solid fa-floppy-disk"></i> Simpan</button>
                                                            <button type="submit" name="aksi" value="hapus_voucher" class="btn-action" onclick="return confirm('Yakin ingin menghapus voucher <?= htmlspecialchars($vc['kode_voucher']) ?>?')"><i class="fa-solid fa-trash-can"></i></button>
                                                    <?php else: ?>
                                                            <small style="color:var(--text-muted)">Hanya Lihat</small>
                                                    <?php endif; ?>
                                                </td>
                                            </form>
                                        </tr>
                                <?php endwhile; endif; ?>
                        </tbody>
                    </table>
                </div>
                <div class="table-pagination" data-for="tbl-voucher"></div>
            </div>
        </div>

        <!-- PANEL 5: ANALITIK (VIEW AGREGAT) -->
        <div id="panel-analitik" class="content-panel">
            <div class="grid-2">
                <div class="card-section">
                    <div class="card-header-flex">
                        <h3 class="card-title">Omzet per Kategori</h3>
                        <span class="badge-tag">v_omzet_kategori</span>
                    </div>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Kategori</th>
                                    <th>Pesanan</th>
                                    <th>Terjual</th>
                                    <th>Total Omzet</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php if ($qOmzetKat):
                                    while ($ok = mysqli_fetch_assoc($qOmzetKat)): ?>
                                            <tr>
                                                <td><strong><?= htmlspecialchars($ok['nama_kategori']) ?></strong></td>
                                                <td><?= $ok['jumlah_pesanan'] ?></td>
                                                <td><?= $ok['total_item_terjual'] ?> pcs</td>
                                                <td><strong><?= rupiah($ok['total_omzet']) ?></strong></td>
                                            </tr>
                                    <?php endwhile; endif; ?>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="card-section">
                    <div class="card-header-flex">
                        <h3 class="card-title">Rekap Metode Pembayaran</h3>
                        <span class="badge-tag">Query 2.1 (GROUP BY)</span>
                    </div>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Metode</th>
                                    <th>Transaksi</th>
                                    <th>Total Diskon</th>
                                    <th>Pendapatan</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php if ($qMetodeBayar):
                                    while ($mb = mysqli_fetch_assoc($qMetodeBayar)): ?>
                                            <tr>
                                                <td><strong><?= htmlspecialchars($mb['metode_bayar']) ?></strong></td>
                                                <td><?= $mb['jumlah_pesanan'] ?>x</td>
                                                <td><?= rupiah($mb['total_diskon']) ?></td>
                                                <td><strong><?= rupiah($mb['total_pendapatan']) ?></strong></td>
                                            </tr>
                                    <?php endwhile; endif; ?>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- PANEL 6: MULTI-TABLE JOIN (TERMASUK MULTI ADD-ON & JOIN KE-3) -->
        <div id="panel-join" class="content-panel">
            <div class="card-section" style="margin-bottom: 28px;">
                <div class="card-header-flex">
                    <div>
                        <h3 class="card-title">1. Lembar Kerja Dekorasi Kue Custom (Multi Add-on via <code>detail_pesanan_addon</code>)</h3>
                        <p class="card-subtitle">Satu pesanan kue kini dapat memuat banyak add-on sekaligus menggunakan <code>GROUP_CONCAT</code>.</p>
                    </div>
                    <span class="badge-tag">JOIN 6 Tabel + Multi Add-on</span>
                </div>
                <div class="table-toolbar" data-for="tbl-custom-join">
                    <div class="toolbar-search">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" class="tbl-search" placeholder="Cari No. Order, pelanggan, produk, add-on, atau ucapan...">
                    </div>
                    <div class="toolbar-filters">
                        <select class="tbl-per-page select-box">
                            <option value="10" selected>10 / hal</option>
                            <option value="25">25 / hal</option>
                            <option value="50">50 / hal</option>
                            <option value="100">100 / hal</option>
                        </select>
                    </div>
                </div>
                <div class="table-container">
                    <table id="tbl-custom-join" data-paginated="true">
                        <thead>
                            <tr>
                                <th>No. Order</th>
                                <th>Pelanggan</th>
                                <th>Produk</th>
                                <th>Porsi</th>
                                <th>Daftar Multi Add-on</th>
                                <th>Ucapan di Kue</th>
                                <th>Subtotal</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($qCustomJoin):
                                while ($cj = mysqli_fetch_assoc($qCustomJoin)): ?>
                                        <tr>
                                            <td><strong><?= htmlspecialchars($cj['no_order']) ?></strong></td>
                                            <td><?= htmlspecialchars($cj['nama_pelanggan']) ?></td>
                                            <td><strong><?= htmlspecialchars($cj['nama_produk']) ?></strong></td>
                                            <td><?= htmlspecialchars($cj['nama_porsi']) ?></td>
                                            <td><span class="pill-badge pill-half"><?= htmlspecialchars($cj['nama_addon']) ?></span></td>
                                            <td style="color:var(--primary); font-weight:600;">"<?= htmlspecialchars($cj['tulisan_kue']) ?>"</td>
                                            <td><strong><?= rupiah($cj['subtotal_item']) ?></strong></td>
                                        </tr>
                                <?php endwhile; endif; ?>
                        </tbody>
                    </table>
                </div>
                <div class="table-pagination" data-for="tbl-custom-join"></div>
            </div>

            <div class="card-section">
                <div class="card-header-flex">
                    <div>
                        <h3 class="card-title">2. Evaluasi Penggunaan Voucher & Loyalitas Pelanggan (Query JOIN ke-3)</h3>
                        <p class="card-subtitle">Menggabungkan tabel <code>pesanan</code>, <code>pelanggan</code>, dan <code>voucher_promo</code> lengkap dengan nomor telepon asli.</p>
                    </div>
                    <span class="badge-tag">Tambahan Query JOIN ke-3</span>
                </div>
                <div class="table-toolbar" data-for="tbl-voucher-join">
                    <div class="toolbar-search">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" class="tbl-search" placeholder="Cari No. Order, pelanggan, atau kode voucher...">
                    </div>
                    <div class="toolbar-filters">
                        <select class="tbl-per-page select-box">
                            <option value="10" selected>10 / hal</option>
                            <option value="25">25 / hal</option>
                            <option value="50">50 / hal</option>
                            <option value="100">100 / hal</option>
                        </select>
                    </div>
                </div>
                <div class="table-container">
                    <table id="tbl-voucher-join" data-paginated="true">
                        <thead>
                            <tr>
                                <th>No. Order</th>
                                <th>Tgl Kirim</th>
                                <th>Nama Pelanggan</th>
                                <th>No. Telepon (Asli)</th>
                                <th>Kode Voucher</th>
                                <th>Masa Berlaku Promo</th>
                                <th>Nominal Hemat</th>
                                <th>Total Bayar</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($qJoinVoucher):
                                while ($jv = mysqli_fetch_assoc($qJoinVoucher)): ?>
                                        <tr>
                                            <td><strong><?= htmlspecialchars($jv['no_order']) ?></strong></td>
                                            <td><?= htmlspecialchars($jv['tanggal_kirim']) ?></td>
                                            <td><?= htmlspecialchars($jv['nama_pelanggan']) ?></td>
                                            <td><code><?= htmlspecialchars($jv['no_telepon']) ?></code></td>
                                            <td><span class="pill-badge pill-slice"><?= htmlspecialchars($jv['kode_voucher']) ?></span></td>
                                            <td><small><?= htmlspecialchars($jv['tgl_mulai']) ?> s/d <?= htmlspecialchars($jv['tgl_berakhir']) ?></small></td>
                                            <td style="color:var(--green); font-weight:700;">- <?= rupiah($jv['diskon_voucher']) ?></td>
                                            <td><strong><?= rupiah($jv['total_bayar']) ?></strong></td>
                                        </tr>
                                <?php endwhile; endif; ?>
                        </tbody>
                    </table>
                </div>
                <div class="table-pagination" data-for="tbl-voucher-join"></div>
            </div>
        </div>
    </main>

    <script src="script.js?v=4"></script>
</body>
</html>