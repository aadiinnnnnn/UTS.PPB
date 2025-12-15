<?php
include 'koneksi.php';

$id = $_POST['product_id'];
$name = $_POST['name'];
$price = $_POST['price'];
$description = $_POST['description'];

// Update data berdasarkan ID
$query = "UPDATE products SET name='$name', price='$price', description='$description' WHERE product_id='$id'";

if ($connect->query($query) === TRUE) {
    echo json_encode(["success" => true, "message" => "Berhasil diupdate"]);
} else {
    echo json_encode(["success" => false, "message" => "Gagal: " . $connect->error]);
}
?>