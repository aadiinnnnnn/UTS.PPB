<?php
include 'koneksi.php';
file_put_contents('log.txt', print_r($_POST, true));
$name = $_POST['name'];
$price = $_POST['price'];
$description = $_POST['description'];
$image_url = $_POST['image_url'];

$category_id = $_POST['category_id']; // Menangkap data kategori (1, 2, atau 3)
$is_popular = $_POST['is_popular'];
// ----------------------------

// Pastikan query INSERT menyertakan category_id
$query = "INSERT INTO products (name, price, description, image_url, category_id, is_popular) 
          VALUES ('$name', '$price', '$description', '$image_url', '$category_id', '$is_popular')";

if ($connect->query($query) === TRUE) {
    echo json_encode(["success" => true, "message" => "Berhasil"]);
} else {
    echo json_encode(["success" => false, "message" => "Gagal: " . $connect->error]);
}
?>