-- ============================================================================
-- MIGRASI ONGKIR BERBASIS JARAK & PETA (BASIS DATA LANJUT)
-- Jalankan file ini di phpMyAdmin / MySQL pada database db_dapurmanis
-- tanpa menghapus data pesanan yang sudah ada.
-- ============================================================================

USE db_dapurmanis;

-- 1. Tambah kolom koordinat & jarak pada tabel pesanan
ALTER TABLE pesanan
    ADD COLUMN IF NOT EXISTS latitude_tujuan DECIMAL(10,7) DEFAULT NULL AFTER alamat_tujuan,
    ADD COLUMN IF NOT EXISTS longitude_tujuan DECIMAL(10,7) DEFAULT NULL AFTER latitude_tujuan,
    ADD COLUMN IF NOT EXISTS jarak_km DECIMAL(6,2) DEFAULT NULL AFTER longitude_tujuan;

-- 2. Buat tabel pengaturan_toko untuk menyimpan titik lokasi toko & tarif ongkir
CREATE TABLE IF NOT EXISTS pengaturan_toko (
    id_toko INT PRIMARY KEY DEFAULT 1,
    nama_toko VARCHAR(100) NOT NULL DEFAULT 'Dapur Manis Bakery & Patisserie',
    alamat_toko VARCHAR(255) NOT NULL DEFAULT 'Jl. Cempaka Manis No. 45, Surabaya',
    latitude DECIMAL(10,7) NOT NULL DEFAULT -7.3114000,
    longitude DECIMAL(10,7) NOT NULL DEFAULT 112.7289000,
    ongkir_dasar DECIMAL(10,2) NOT NULL DEFAULT 5000.00,
    jarak_dasar_km DECIMAL(5,2) NOT NULL DEFAULT 2.00,
    tarif_per_km DECIMAL(10,2) NOT NULL DEFAULT 2500.00
) ENGINE=InnoDB;

INSERT IGNORE INTO pengaturan_toko (id_toko, nama_toko, alamat_toko, latitude, longitude, ongkir_dasar, jarak_dasar_km, tarif_per_km) VALUES
(1, 'Dapur Manis Bakery & Patisserie', 'Jl. Cempaka Manis No. 45, Surabaya', -7.3114000, 112.7289000, 5000.00, 2.00, 2500.00);
