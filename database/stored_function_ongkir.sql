-- ============================================================================
-- STORED FUNCTION ONGKIR (OPSIONAL - BASIS DATA LANJUT)
-- Catatan: Jika di XAMPP MariaDB terjadi crash saat CREATE FUNCTION,
-- jalankan terlebih dahulu `mysql_upgrade -u root` di XAMPP Shell,
-- atau langsung gunakan aplikasi (api_katalog.php sudah otomatis fallback ke PHP).
-- ============================================================================

USE db_dapurmanis;

DELIMITER $$
CREATE FUNCTION fn_hitung_jarak_km(
    lat1 DECIMAL(10,7), lon1 DECIMAL(10,7),
    lat2 DECIMAL(10,7), lon2 DECIMAL(10,7)
) RETURNS DECIMAL(6,2)
DETERMINISTIC
BEGIN
    DECLARE r_earth DOUBLE DEFAULT 6371.0;
    DECLARE dlat DOUBLE;
    DECLARE dlon DOUBLE;
    DECLARE a DOUBLE;
    DECLARE c DOUBLE;
    SET dlat = RADIANS(lat2 - lat1);
    SET dlon = RADIANS(lon2 - lon1);
    SET a = SIN(dlat / 2) * SIN(dlat / 2) +
            COS(RADIANS(lat1)) * COS(RADIANS(lat2)) *
            SIN(dlon / 2) * SIN(dlon / 2);
    SET c = 2 * ATAN2(SQRT(a), SQRT(1 - a));
    RETURN ROUND(r_earth * c, 2);
END$$

CREATE FUNCTION fn_hitung_ongkir(jarak DECIMAL(6,2)) RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_dasar DECIMAL(10,2) DEFAULT 5000.00;
    DECLARE v_jarak_dasar DECIMAL(5,2) DEFAULT 2.00;
    DECLARE v_per_km DECIMAL(10,2) DEFAULT 2500.00;
    DECLARE v_tambahan_km INT DEFAULT 0;

    SELECT ongkir_dasar, jarak_dasar_km, tarif_per_km
    INTO v_dasar, v_jarak_dasar, v_per_km
    FROM pengaturan_toko
    WHERE id_toko = 1
    LIMIT 1;

    IF jarak <= v_jarak_dasar THEN
        RETURN v_dasar;
    END IF;

    SET v_tambahan_km = CEIL(jarak - v_jarak_dasar);
    RETURN v_dasar + (v_tambahan_km * v_per_km);
END$$
DELIMITER ;
