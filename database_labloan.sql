-- Menghapus database jika sudah ada (opsional)
DROP DATABASE IF EXISTS labloan_db;
CREATE DATABASE labloan_db;
USE labloan_db;

-- Tabel Users
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nama VARCHAR(100),
    email VARCHAR(100) UNIQUE
);

-- Tabel Items
CREATE TABLE items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nama_barang VARCHAR(100),
    deskripsi TEXT,
    stok_total INT CHECK (stok_total >= 0)
);

-- Tabel Loans
CREATE TABLE loans (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    item_id INT,
    tanggal_pinjam DATE,
    tanggal_kembali DATE NULL,
    status ENUM('borrowed', 'returned') DEFAULT 'borrowed',
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (item_id) REFERENCES items(id)
);

-- Contoh Data Awal (Opsional)
INSERT INTO items (nama_barang, deskripsi, stok_total) VALUES 
('Solder Listrik', 'Solder 60W dengan pengatur suhu', 10),
('Multimeter Digital', 'Alat ukur tegangan dan arus', 5);