CREATE DATABASE IF NOT EXISTS rodacare_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE rodacare_db;

CREATE TABLE IF NOT EXISTS pelanggan (
  id_pelanggan BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nama_lengkap VARCHAR(255) NOT NULL,
  no_hp VARCHAR(20) NOT NULL,
  alamat_pelanggan TEXT NOT NULL,
  pekerjaan VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS kendaraan (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  no_plat VARCHAR(255) NOT NULL UNIQUE,
  jenis_kendaraan ENUM('Matic','Manual Transmisi') NOT NULL,
  no_stnk VARCHAR(255) NOT NULL UNIQUE,
  tahun_pembuatan YEAR NOT NULL,
  nama_pemilik VARCHAR(255) NOT NULL,
  warna_kendaraan VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS daftar_service (
  id_servis_pelanggan BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  no_plat VARCHAR(255) NOT NULL,
  id_pelanggan BIGINT UNSIGNED NOT NULL,
  keluhan_kendaraan TEXT NOT NULL,
  tanggal_servis DATE NOT NULL,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  CONSTRAINT fk_ds_kendaraan FOREIGN KEY (no_plat) REFERENCES kendaraan(no_plat) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_ds_pelanggan FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS data_service (
  id_data_service BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_servis_pelanggan BIGINT UNSIGNED NOT NULL UNIQUE,
  estimasi_service DECIMAL(12,2) NOT NULL,
  nama_mekanik VARCHAR(255) NOT NULL,
  sparepart_pengganti TEXT NULL,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  CONSTRAINT fk_data_ds FOREIGN KEY (id_servis_pelanggan) REFERENCES daftar_service(id_servis_pelanggan) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS pembayaran_service (
  id_pembayaran BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_servis_pelanggan BIGINT UNSIGNED NOT NULL UNIQUE,
  jumlah_biaya_servis DECIMAL(12,2) NOT NULL,
  jenis_pembayaran ENUM('Cash / Tunai','Non Tunai') NULL,
  keterangan TEXT NULL,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  CONSTRAINT fk_bayar_ds FOREIGN KEY (id_servis_pelanggan) REFERENCES daftar_service(id_servis_pelanggan) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
