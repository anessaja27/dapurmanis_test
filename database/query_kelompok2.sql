-- ============================================================================
-- UJIAN SUMATIF SEMESTER GASAL 2026/2027 - BASIS DATA LANJUT
-- File: query_kelompok2.sql (Kumpulan Query Bab 1-3 & Uji Stored Procedure Bab 7)
-- Prodi: D4 Manajemen Informatika - Universitas Negeri Surabaya
-- Studi Kasus: E-Commerce Bakery & Patisserie "Dapur Manis" (db_dapurmanis)
-- Anggota Kelompok:
-- 1. Dilla Angelina Damiri (25091397095)
-- 2. Rafael Maulana        (25091397111)
-- 3. Andrasena Nugraha     (25091397129)
-- ============================================================================

USE db_dapurmanis;


-- ============================================================================
-- SOAL 2: SQL 1 TABEL (BAB 1)
-- ============================================================================

-- [Query 2.1] Fungsi Agregat + GROUP BY & ORDER BY
-- Pertanyaan Bisnis: Berapa jumlah pesanan, total diskon yang diberikan, dan total pendapatan bersih untuk setiap metode pembayaran guna rekonsiliasi keuangan mingguan?
SELECT 
    metode_bayar,
    COUNT(*) AS jumlah_pesanan,
    SUM(diskon_voucher) AS total_diskon_diberikan,
    SUM(total_bayar) AS total_pendapatan,
    ROUND(AVG(total_bayar), 2) AS rata_rata_nilai_pesanan
FROM pesanan
WHERE status_pesanan != 'Dibatalkan'
GROUP BY metode_bayar
ORDER BY total_pendapatan DESC;


-- [Query 2.2] Operator LIKE
-- Pertanyaan Bisnis: Menu kue apa saja di katalog Dapur Manis yang memiliki varian rasa atau deskripsi berbahan dasar Cokelat ('Chocolate'/'cokelat') atau Matcha untuk kampanye promosi bertema khusus?
SELECT 
    id_produk,
    nama_produk,
    deskripsi,
    status_aktif
FROM produk
WHERE nama_produk LIKE '%Chocolate%' 
   OR nama_produk LIKE '%Matcha%' 
   OR deskripsi LIKE '%cokelat%';


-- [Query 2.3] Operasi Aritmatika
-- Pertanyaan Bisnis: Berapa margin keuntungan bersih per unit, persentase profit margin, dan estimasi total laba kotor jika seluruh stok varian ukuran utuh ('whole') habis terjual?
SELECT 
    id_varian,
    nama_porsi,
    harga_modal,
    harga_jual,
    (harga_jual - harga_modal) AS laba_per_unit,
    ROUND(((harga_jual - harga_modal) / harga_modal) * 100, 2) AS persentase_margin,
    stok,
    ((harga_jual - harga_modal) * stok) AS potensi_laba_total_stok
FROM varian_porsi
WHERE kode_porsi = 'whole'
ORDER BY potensi_laba_total_stok DESC;



-- ============================================================================
-- SOAL 3: SQL MULTI TABEL / JOIN (BAB 2)
-- ============================================================================

-- [Query 3.1] JOIN Menggabungkan >= 3 Tabel (6 Tabel Sekaligus via Tabel Perantara Add-on)
-- Pertanyaan Bisnis: Bagaimana rincian lengkap pesanan pelanggan yang membeli kue dengan tulisan ucapan beserta daftar aksesoris (add-on) yang dipilih untuk panduan produksi tim dekorasi dapur?
SELECT 
    ps.no_order,
    ps.tanggal_kirim,
    COALESCE(pl.nama_pelanggan, 'Walk-in Guest') AS nama_pelanggan,
    pr.nama_produk,
    vp.nama_porsi,
    dp.tulisan_kue,
    COALESCE(GROUP_CONCAT(ad.nama_addon SEPARATOR ', '), 'Tanpa Add-on') AS daftar_addon,
    dp.qty,
    dp.subtotal_item
FROM detail_pesanan dp
JOIN pesanan ps ON dp.id_pesanan = ps.id_pesanan
LEFT JOIN pelanggan pl ON ps.id_pelanggan = pl.id_pelanggan
JOIN varian_porsi vp ON dp.id_varian = vp.id_varian
JOIN produk pr ON vp.id_produk = pr.id_produk
LEFT JOIN detail_pesanan_addon dpa ON dp.id_detail = dpa.id_detail
LEFT JOIN addon_kue ad ON dpa.id_addon = ad.id_addon
WHERE dp.tulisan_kue IS NOT NULL
GROUP BY 
    dp.id_detail, ps.no_order, ps.tanggal_kirim, 
    pl.nama_pelanggan, pr.nama_produk, vp.nama_porsi, 
    dp.tulisan_kue, dp.qty, dp.subtotal_item
ORDER BY ps.tanggal_kirim ASC;


-- [Query 3.2] LEFT JOIN yang Berbeda dari INNER JOIN (Skenario Pelanggan)
-- Pertanyaan Bisnis: Siapa saja pelanggan terdaftar yang sama sekali belum pernah melakukan pemesanan kue agar tim marketing dapat mengirimkan pesan pengingat voucher 'MANISBARU' via WhatsApp?
SELECT 
    pl.id_pelanggan,
    pl.nama_pelanggan,
    pl.no_telepon,
    pl.kota,
    pl.tanggal_daftar,
    ps.id_pesanan
FROM pelanggan pl
LEFT JOIN pesanan ps ON pl.id_pelanggan = ps.id_pelanggan
WHERE ps.id_pesanan IS NULL
ORDER BY pl.tanggal_daftar ASC;


-- [Query 3.3] LEFT JOIN Tambahan (Skenario Pembeli Walk-in / Non-Member)
-- Pertanyaan Bisnis: Transaksi pesanan mana saja yang dilakukan oleh pembeli tamu (walk-in guest tanpa akun pelanggan) dan berapa total nilainya?
SELECT 
    ps.id_pesanan,
    ps.no_order,
    ps.tanggal_pesanan,
    ps.opsi_pengiriman,
    ps.metode_bayar,
    ps.total_bayar,
    pl.nama_pelanggan
FROM pesanan ps
LEFT JOIN pelanggan pl ON ps.id_pelanggan = pl.id_pelanggan
WHERE pl.id_pelanggan IS NULL;



-- ============================================================================
-- SOAL 4: SUBQUERY (BAB 3)
-- ============================================================================

-- [Query 4.1] Subquery di WHERE
-- Pertanyaan Bisnis: Varian produk kue apa saja yang memiliki harga jual di atas rata-rata harga jual seluruh varian menu di Dapur Manis untuk dikategorikan sebagai lini produk premium?
SELECT 
    vp.id_varian,
    pr.nama_produk,
    vp.nama_porsi,
    vp.harga_jual
FROM varian_porsi vp
JOIN produk pr ON vp.id_produk = pr.id_produk
WHERE vp.harga_jual > (
    SELECT AVG(harga_jual) FROM varian_porsi
)
ORDER BY vp.harga_jual DESC;


-- [Query 4.2] Subquery di FROM / Derived Table
-- Pertanyaan Bisnis: Kategori menu mana saja yang menghasilkan rata-rata harga jual varian di atas Rp 55.000 untuk evaluasi penetapan batas minimum belanja voucher?
SELECT 
    sub.nama_kategori,
    sub.jumlah_varian,
    ROUND(sub.rata_harga_jual, 2) AS rata_rata_harga
FROM (
    SELECT 
        k.nama_kategori,
        COUNT(vp.id_varian) AS jumlah_varian,
        AVG(vp.harga_jual) AS rata_harga_jual
    FROM kategori k
    JOIN produk p ON k.id_kategori = p.id_kategori
    JOIN varian_porsi vp ON p.id_produk = vp.id_produk
    GROUP BY k.id_kategori, k.nama_kategori
) AS sub
WHERE sub.rata_harga_jual > 55000
ORDER BY rata_rata_harga DESC;


-- [Query 4.3] Correlated Subquery
-- Pertanyaan Bisnis: Produk dan varian porsi apa yang memiliki harga jual paling mahal pada masing-masing produk kue sebagai acuan harga tertinggi di katalog?
SELECT 
    p.nama_produk,
    vp1.kode_porsi,
    vp1.nama_porsi,
    vp1.harga_jual
FROM varian_porsi vp1
JOIN produk p ON vp1.id_produk = p.id_produk
WHERE vp1.harga_jual = (
    SELECT MAX(vp2.harga_jual)
    FROM varian_porsi vp2
    WHERE vp2.id_produk = vp1.id_produk
)
ORDER BY vp1.harga_jual DESC;



-- ============================================================================
-- SOAL 8: PERINTAH UJI STORED PROCEDURE / CALL (BAB 7)
-- ============================================================================

-- [Uji Procedure 8.1] Parameter IN + Validasi SIGNAL (Skenario Ditolak Validasi)
-- Pertanyaan Bisnis: Bagaimana sistem menolak otomatis apabila admin mencoba menambahkan varian porsi baru dengan harga jual yang lebih rendah daripada harga modalnya?
CALL sp_tambah_varian_produk(1, 'mini', 'Mini Cup 100ml', 20000.00, 15000.00, 10);


-- [Uji Procedure 8.2] Parameter IN + Validasi SIGNAL (Skenario Berhasil)
-- Pertanyaan Bisnis: Bagaimana proses penambahan varian porsi baru ('Mini Cup 100ml') pada produk Strawberry Shortcake apabila harga jual sudah lebih tinggi dari modal dan stok valid?
CALL sp_tambah_varian_produk(1, 'mini', 'Mini Cup 100ml', 10000.00, 16000.00, 20);


-- [Uji Procedure 8.3] Parameter OUT
-- Pertanyaan Bisnis: Berapa total jumlah pesanan berstatus 'Selesai' dan total akumulasi nominal belanja pelanggan atas nama Citra Kirana Dewi (ID Pelanggan 3)?
CALL sp_ringkasan_belanja_pelanggan(3, @total_transaksi, @total_belanja);
SELECT @total_transaksi AS jumlah_pesanan_selesai, @total_belanja AS total_akumulasi_belanja;


-- [Uji Procedure 8.4] Transaksi Multi-Tabel (COMMIT + Pemicu Trigger Pengurang Stok)
-- Pertanyaan Bisnis: Bagaimana proses transaksi cepat untuk pesanan baru pelanggan Alya Putri Maharani (ID 1) membeli 2 potong Strawberry Shortcake sehingga pesanan tercatat, poin bertambah, dan stok otomatis berkurang?
CALL sp_proses_checkout_cepat('DM-20261215-9901', 1, 1, 2, 'Selamat Wisuda!', 'pickup', 'Ambil Sendiri di Toko Dapur Manis', 'QRIS');


-- [Uji Procedure 8.5] Transaksi Multi-Tabel (ROLLBACK Saat Stok Tidak Mencukupi)
-- Pertanyaan Bisnis: Bagaimana mekanisme pembatalan otomatis (ROLLBACK) apabila pelanggan memesan jumlah kuantitas kue melebihi sisa stok yang tersedia di dapur?
CALL sp_proses_checkout_cepat('DM-20261215-9902', 1, 1, 999, NULL, 'pickup', 'Ambil Sendiri di Toko Dapur Manis', 'QRIS');

-- [Uji Procedure 8.6] Uji Pembatasan Hak Akses User 'app_checkout'@'localhost' (INSERT Langsung Ditolak)
-- Pertanyaan Bisnis: Bagaimana sistem keamanan basis data mencegah user aplikasi checkout ('app_checkout') melakukan bypass dengan menyisipkan data pesanan secara langsung ke tabel pesanan tanpa melalui prosedur resmi?
-- Catatan: Dijalankan setelah login sebagai user 'app_checkout'@'localhost' (Menghasilkan ERROR 1142: INSERT command denied)
INSERT INTO pesanan (no_order, tanggal_kirim, alamat_tujuan, subtotal_produk, total_bayar)
VALUES ('DM-ILEGAL-001', CURDATE(), 'Tes Bypass Langsung', 50000.00, 50000.00);