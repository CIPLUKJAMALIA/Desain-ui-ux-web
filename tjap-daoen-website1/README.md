# TJAP DAOEN Website

Website company profile/katalog kopi dan admin panel berbasis **PHP Native + MySQL**. Dibuat agar dapat dijalankan di VS Code dengan Laragon (tanpa Node.js).

## Fitur
- Landing page responsif: Home, Coffee, Discovery, Story, Guide, Contact.
- Katalog produk dengan filter kategori dan halaman detail.
- Form pemesanan yang membuka WhatsApp.
- Admin login/logout, dashboard, tambah/edit/hapus produk.
- Database MySQL dan konfigurasi terpisah.

## Cara menjalankan di Laragon
1. Extract folder `tjap-daoen-website` ke `C:\laragon\www\`.
2. Jalankan Laragon, klik **Start All**.
3. Buka `http://localhost/phpmyadmin`.
4. Pilih menu **Import**, pilih file `database/tjap_daoen.sql`, lalu klik **Import/Go**.
5. Pastikan pengaturan di `config/database.php` sesuai. Default Laragon: host `localhost`, user `root`, password kosong, database `tjap_daoen`.
6. Buka `http://localhost/tjap-daoen-website/`.
7. Admin: `http://localhost/tjap-daoen-website/admin/login.php`.

## Login admin demo
- Email: `admin@tjapdaoen.com`
- Password: `password`

Segera ganti password demo untuk penggunaan sungguhan. Untuk mengganti password admin, buat hash PHP dengan `password_hash('password_baru', PASSWORD_DEFAULT)` lalu update kolom `admins.password` di phpMyAdmin.

## Catatan aset
Gambar referensi visual di PDF diekstrak dan digunakan sebagai aset tampilan. Beberapa foto kemasan produk dipotong dari screenshot katalog pada PDF, sehingga kualitasnya mengikuti resolusi dokumen sumber. Ganti file di `assets/images/` dengan foto produk asli bila sudah tersedia.
