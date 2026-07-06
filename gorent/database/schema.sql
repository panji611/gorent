-- Skema database untuk aplikasi GoRent
-- Jalankan: mysql -uroot < database/schema.sql
-- Aman dijalankan ulang (IF NOT EXISTS / guard pada sample data).

CREATE DATABASE IF NOT EXISTS gorent_db
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE gorent_db;

-- ========================= USERS =========================
CREATE TABLE IF NOT EXISTS users (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    password      VARCHAR(255) NOT NULL,
    email         VARCHAR(100) NOT NULL,
    nama_lengkap  VARCHAR(100) NOT NULL,
    role          VARCHAR(20)  NOT NULL,           -- ADMIN / PENYEWA
    created_at    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- Akun contoh (password tanpa hash, sesuai kode aplikasi)
INSERT INTO users (username, password, email, nama_lengkap, role)
SELECT 'admin', 'admin123', 'admin@gorent.com', 'Administrator', 'ADMIN'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'admin');

INSERT INTO users (username, password, email, nama_lengkap, role)
SELECT 'penyewa', 'penyewa123', 'penyewa@gorent.com', 'Budi Penyewa', 'PENYEWA'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'penyewa');

-- ========================= KENDARAAN =========================
CREATE TABLE IF NOT EXISTS kendaraan (
    id                  BIGINT AUTO_INCREMENT PRIMARY KEY,
    nama                VARCHAR(100) NOT NULL,
    tipe                VARCHAR(20)  NOT NULL,      -- 'Mobil' / 'Motor'
    plat_nomor          VARCHAR(20)  NOT NULL UNIQUE,
    harga_per_hari      DOUBLE       NOT NULL,
    tersedia            BOOLEAN      DEFAULT TRUE,
    -- Atribut Mobil
    transmisi           VARCHAR(20),
    kapasitas_penumpang INT,
    kategori            VARCHAR(30),
    -- Atribut bersama
    jenis_bahan_bakar   VARCHAR(20),
    -- Atribut Motor
    jenis_motor         VARCHAR(30),
    kapasitas_mesin     INT
);

-- Sample kendaraan untuk testing
INSERT INTO kendaraan (nama, tipe, plat_nomor, harga_per_hari, tersedia, transmisi, kapasitas_penumpang, kategori, jenis_bahan_bakar)
SELECT 'Toyota Avanza', 'Mobil', 'B 1234 ABC', 350000, TRUE, 'Manual', 7, 'MPV', 'Bensin'
WHERE NOT EXISTS (SELECT 1 FROM kendaraan WHERE plat_nomor = 'B 1234 ABC');

INSERT INTO kendaraan (nama, tipe, plat_nomor, harga_per_hari, tersedia, transmisi, kapasitas_penumpang, kategori, jenis_bahan_bakar)
SELECT 'Honda Brio', 'Mobil', 'B 5678 DEF', 300000, TRUE, 'Automatic', 5, 'City Car', 'Bensin'
WHERE NOT EXISTS (SELECT 1 FROM kendaraan WHERE plat_nomor = 'B 5678 DEF');

INSERT INTO kendaraan (nama, tipe, plat_nomor, harga_per_hari, tersedia, jenis_motor, kapasitas_mesin, jenis_bahan_bakar)
SELECT 'Honda Vario 150', 'Motor', 'B 9012 GHI', 100000, TRUE, 'Matic', 150, 'Bensin'
WHERE NOT EXISTS (SELECT 1 FROM kendaraan WHERE plat_nomor = 'B 9012 GHI');

INSERT INTO kendaraan (nama, tipe, plat_nomor, harga_per_hari, tersedia, jenis_motor, kapasitas_mesin, jenis_bahan_bakar)
SELECT 'Yamaha NMAX', 'Motor', 'B 3456 JKL', 120000, TRUE, 'Matic', 155, 'Bensin'
WHERE NOT EXISTS (SELECT 1 FROM kendaraan WHERE plat_nomor = 'B 3456 JKL');

-- ========================= TRANSAKSI =========================
CREATE TABLE IF NOT EXISTS transaksi (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    penyewa_id      BIGINT     NOT NULL,
    kendaraan_id    BIGINT     NOT NULL,
    tanggal_mulai   DATETIME   NOT NULL,
    tanggal_selesai DATETIME   NOT NULL,
    total_harga     DOUBLE     NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'PENDING',  -- PENDING / BERLANGSUNG / SELESAI
    waktu_transaksi DATETIME   DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (penyewa_id)   REFERENCES users(id),
    FOREIGN KEY (kendaraan_id) REFERENCES kendaraan(id)
);

-- ========================= PEMBAYARAN =========================
CREATE TABLE IF NOT EXISTS pembayaran (
    id                BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaksi_id      BIGINT     NOT NULL,
    metode_pembayaran VARCHAR(30),
    status            VARCHAR(20) NOT NULL DEFAULT 'MENUNGGU',  -- MENUNGGU / BERHASIL
    bukti_pembayaran  VARCHAR(255),
    waktu_pembayaran  DATETIME   DEFAULT CURRENT_TIMESTAMP,
    waktu_konfirmasi  DATETIME   NULL,
    FOREIGN KEY (transaksi_id) REFERENCES transaksi(id)
);
