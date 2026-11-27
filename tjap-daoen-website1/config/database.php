<?php
// Sesuaikan dengan pengaturan MySQL Laragon.
$host='localhost'; $dbname='tjap_daoen'; $username='root'; $password='';
try { $pdo=new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4",$username,$password,[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]); }
catch(PDOException $e){ http_response_code(500); die('Koneksi database gagal. Pastikan database tjap_daoen sudah di-import melalui phpMyAdmin. <br>Detail: '.htmlspecialchars($e->getMessage())); }
