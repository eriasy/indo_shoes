-- DATA TIER COMPONENT: DATABASE DESIGN FOR INDO SHOES PLATFORM [cite: 93, 102]

-- Tabel 1: users (Kredensial Akun) [cite: 103, 104]
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('Admin', 'Member') DEFAULT 'Member',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel 2: brands (Profil Produsen Sepatu Lokal Mitra) [cite: 111, 112]
CREATE TABLE brands (
    id INT PRIMARY KEY AUTO_INCREMENT,
    brand_name VARCHAR(50) NOT NULL,
    logo_url VARCHAR(255),
    description TEXT
);

-- Tabel 3: categories (Klasifikasi Tipe Aktivitas & Gender) [cite: 115, 116]
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL,
    gender_target ENUM('Man', 'Women', 'Unisex') NOT NULL
);

-- Tabel 4: products (Detail Unit Spesifikasi Produk) [cite: 120, 121]
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    brand_id INT,
    category_id INT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT,
    image_url VARCHAR(255),
    stock INT,
    FOREIGN KEY (brand_id) REFERENCES brands(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

-- DATA INSERTS AWAL UNTUK PENGUJIAN INTEGRASI [cite: 102]
INSERT INTO brands (brand_name, logo_url, description) VALUES
('Johnson', 'img/home/Logo.png', 'Merek sepatu lokal dengan keunggulan ketahanan harian.'),
('Athletica', 'img/home/Logo.png', 'Sepatu olahraga lokal berteknologi bantalan fleksibel.'),
('Aero Street', 'img/home/Logo.png', 'Menyediakan sepatu berkualitas terjangkau untuk seluruh kalangan.'),
('Compass', 'img/home/Logo.png', 'Sepatu kanvas legendaris perpaduan kultur modern Indonesia.');

INSERT INTO categories (category_name, gender_target) VALUES 
('Sneakers', 'Unisex'),
('Sports', 'Man'),
('Running', 'Women');