# 🥐 Dapur Manis — E-Commerce Toko Kue & Pastry Online (UAS PemWeb)

Proyek ini dibuat sebagai pemenuhan tugas **Ujian Akhir Semester (UAS)** mata kuliah **Pemrograman Web**, Program Studi Sarjana Terapan Manajemen Informatika, Universitas Negeri Surabaya.

Website ini bertema **Toko Kue & Pastry Dapur Manis**, dibangun menggunakan standar arsitektur web modern dengan **HTML5**, **CSS3 (Burgundy & Warm Beige Aesthetic)**, **JavaScript murni (Vanilla JS)**, serta backend terintegrasi **PHP & Basis Data MySQL (db_dapurmanis)**.

---

## 📋 Fitur Utama Sistem

1. **Branding & Logo Visual Elegan**: Menggunakan identitas visual toko kue melingkar berpadu hangat dengan palet burgundy & warm cream (`logo.png`).
2. **Katalog Produk Terintegrasi Database (`db_dapurmanis`)**:
   - Memuat 20 varian menu kue, pastry, donat, dan cookies lengkap dengan foto HD, deskripsi, stok, serta pilihan porsi (Slice, Half, Whole).
   - Sinkronisasi dinamis via API backend (`api_katalog.php`) ke MySQL dengan fallback data lokal yang tangguh.
   - Fitur **Filter Kategori Dinamis** instan (Semua, Cake, Pastry, Donat, Cookies).
3. **Smart Voucher System**:
   - Tersedia 5 jenis voucher (`MANISBARU`, `PAGIMANIS`, `ULTAHMANIS`, `DONUT75`, `FREEONGKIR`).
   - Fitur **Smart Voucher Picker**: Pelanggan memilih voucher langsung dari daftar promo tanpa perlu mengetik manual. Sistem memvalidasi syarat belanja secara otomatis di keranjang dan checkout.
4. **Keranjang Belanja Interaktif (Cart Drawer & Floating Button)**:
   - Panel keranjang geser (*slide-in drawer*) dengan rincian item, add-on lilin & topper pisau kue, custom ucapan, kontrol kuantitas, subtotal, dan diskon voucher.
   - Terintegrasi LocalStorage browser dan sinkron ke database pesanan saat checkout.
5. **Formulir Checkout & Sistem Pembayaran Multi-Channel**:
   - Pilihan metode pengiriman: *Delivery* (antar ke alamat) atau *Pickup* (ambil sendiri di toko).
   - Pilihan metode pembayaran: **QRIS Instan**, **Transfer Bank** (BCA, Mandiri, BRI, BNI, BSI, SeaBank), dan **COD**.
   - **Struk Digital & Unduh PDF**: Cetak atau simpan struk resmi transaksi ke format PDF (`Struk-DapurManis-#DM-xxxx.pdf`).
   - **WhatsApp Admin Integration**: Notifikasi otomatis detail order ke WhatsApp Admin toko (`0858-1609-8398`).
6. **Dashboard Admin & Analitik Penjualan (`dashboard.php`)**:
   - Panel administrasi lengkap untuk memantau ringkasan omzet penjualan, grafik transaksi, manajemen stok varian porsi kue, validasi voucher promo, dan update status pesanan.
7. **Formulir Kontak Terpusat & Halaman Profil**:
   - Validasi formulir kontak interaktif, halaman Tentang Kami yang menceritakan visi misi dan tim ahli Dapur Manis.

---

## 📁 Struktur Berkas Proyek

```
DapurManis_UAS_PemWeb/
├── .gitignore               → Konfigurasi file yang diabaikan Git
├── index.html               → Halaman Beranda & Katalog Utama Toko
├── tentang.html             → Halaman Tentang Kami (Visi, Misi, Tim Baker)
├── kontak.html              → Halaman Kontak & Lokasi Dapur Manis
├── style.css                → Stylesheet Utama Desain Burgundy & Warm Beige
├── script.js                → Logika Frontend JavaScript (Katalog, Keranjang, Voucher, Checkout)
├── koneksi.php              → Konfigurasi Koneksi Database MySQL (db_dapurmanis)
├── api_katalog.php          → Endpoint REST API Backend PHP (Katalog, Simpan Order, Validasi Voucher)
├── dashboard.php            → Panel Dashboard Admin & Analitik Penjualan
├── dashboard/               → Modul Antarmuka Tambahan Panel Admin
│   ├── index.php            → Halaman Admin Dashboard
│   ├── script.js            → Script visualisasi grafik & interaksi admin
│   └── style.css            → Desain antarmuka panel admin
├── database/                → Berkas Skema & Data Basis Data MySQL
│   ├── db_dapurmanis.sql    → DDL & DML Lengkap Database db_dapurmanis (8 Tabel)
│   └── query_kelompok2.sql  → Query Analitik SQL Terstruktur
├── images/                  → Direktori Aset Foto Menu Kue, Pastry, dan Tim
├── logo.png                 → Logo Resmi Dapur Manis
└── README.md                → Dokumentasi Proyek UAS Pemrograman Web
```

---

## 🌐 Panduan Menjalankan Sistem

### 1. Menyiapkan Database MySQL
1. Buka aplikasi **XAMPP Control Panel** dan aktifkan modul **Apache** serta **MySQL**.
2. Buka browser dan akses **phpMyAdmin** di `http://localhost/phpmyadmin/`.
3. Buat database baru bernama `db_dapurmanis` (atau langsung import berkas SQL).
4. Klik tab **Import**, pilih berkas `database/db_dapurmanis.sql`, lalu klik **Import / Go**.

### 2. Membuka Website
1. Pastikan folder proyek berada di direktori `htdocs` XAMPP:
   `C:\xampp\htdocs\dapurmanis\`
2. Buka browser dan akses URL berikut:
   - Halaman Utama Pembeli: `http://localhost/dapurmanis/` atau `http://localhost/dapurmanis/index.html`
   - Dashboard Admin: `http://localhost/dapurmanis/dashboard.php`

---

## 👤 Informasi Anggota Kelompok

| No | Nama Mahasiswa | NIM | Peran / Kontribusi |
|:---:|---|---|---|
| 1 | **Dilla Angelina Damiri** | 25091397095 | Frontend UI/UX, Desain Web & Halaman Utama |
| 2 | **Rafael Maulana** | 25091397111 | Basis Data SQL, Skema DDL/DML & Integrasi Data |
| 3 | **Andrasena Nugraha** | 25091397129 | Backend API PHP, Logika Checkout, Dashboard & Git |

**Program Studi**: Sarjana Terapan Manajemen Informatika  
**Jurusan**: Teknik Informatika — Universitas Negeri Surabaya  
**Mata Kuliah**: Pemrograman Web (UAS Gasal 2026/2027)

---

*© 2026 Dapur Manis — Dibuat untuk pemenuhan tugas Ujian Akhir Semester (UAS) Pemrograman Web.*
