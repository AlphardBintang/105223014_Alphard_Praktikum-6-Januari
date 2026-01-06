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