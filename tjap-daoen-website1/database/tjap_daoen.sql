CREATE DATABASE IF NOT EXISTS tjap_daoen CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tjap_daoen;
CREATE TABLE IF NOT EXISTS admins (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(120) NOT NULL UNIQUE, password VARCHAR(255) NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS products (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(150) NOT NULL, category ENUM('Arabica','Robusta') NOT NULL, price INT NOT NULL, stock INT NOT NULL DEFAULT 0, size VARCHAR(50) NOT NULL, description TEXT, image VARCHAR(150) NOT NULL DEFAULT 'arabica-original.jpg', is_active TINYINT(1) NOT NULL DEFAULT 1, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO admins (name,email,password) VALUES ('Administrator','admin@tjapdaoen.com','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi') ON DUPLICATE KEY UPDATE email=email;
INSERT INTO products (name,category,price,stock,size,description,image) VALUES
('Arabica Original','Arabica',85000,20,'±200 gr','Karakter fruity dan aromatic, cocok dinikmati dengan berbagai metode seduh.','arabica-original.jpg'),
('Arabica Wine','Arabica',125000,15,'±200 gr','Varian Arabica dengan karakter fruity yang distinctive.','arabica-wine.jpg'),
('Arabica Blue Mountain','Arabica',100000,20,'±200 gr','Karakter fruity dan smooth dengan aroma yang nyaman untuk dinikmati.','blue-mountain.jpg'),
('Robusta','Robusta',75000,25,'500 gr','Rasa lebih pahit dengan cita rasa kopi yang kuat dan karakter bold.','robusta.jpg');
