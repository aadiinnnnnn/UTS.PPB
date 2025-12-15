<?php
include 'koneksi.php';

$full_name = $_POST['full_name'];
$email = $_POST['email'];
$password = $_POST['password'];

// Cek apakah email sudah ada
$checkEmail = "SELECT * FROM users WHERE email='$email'";
$result = $connect->query($checkEmail);

if ($result->num_rows > 0) {
    echo json_encode(["success" => false, "message" => "Email sudah terdaftar"]);
} else {
    // Enkripsi Password
    $hashed_password = password_hash($password, PASSWORD_DEFAULT);

    $query = "INSERT INTO users (full_name, email, password_hash) VALUES ('$full_name', '$email', '$hashed_password')";

    if ($connect->query($query) === TRUE) {
        echo json_encode(["success" => true, "message" => "Registrasi Berhasil"]);
    } else {
        echo json_encode(["success" => false, "message" => "Gagal: " . $connect->error]);
    }
}
?>