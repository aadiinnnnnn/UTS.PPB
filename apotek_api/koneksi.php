<?php
$host = "localhost";
$user = "root";
$pass = "";
$db   = "apotek";

$connect = new mysqli($host, $user, $pass, $db);

if ($connect->connect_error) {
    die("Koneksi gagal: " . $connect->connect_error);
}

// Header agar bisa diakses dari Flutter
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
?>