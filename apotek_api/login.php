<?php
include 'koneksi.php';

$email = $_POST['email'];
$password = $_POST['password'];

$query = "SELECT * FROM users WHERE email='$email'";
$result = $connect->query($query);

if ($result->num_rows > 0) {
    $user = $result->fetch_assoc();
    // Verifikasi password hash
    if (password_verify($password, $user['password_hash'])) {
        echo json_encode([
            "success" => true,
            "message" => "Login Berhasil",
            "user_id" => $user['user_id'],
            "full_name" => $user['full_name'],
            "email" => $user['email']
        ]);
    } else {
        echo json_encode(["success" => false, "message" => "Password salah"]);
    }
} else {
    echo json_encode(["success" => false, "message" => "Email tidak ditemukan"]);
}
?>