<?php
include 'koneksi.php';

$id = $_POST['product_id'];

$query = "DELETE FROM products WHERE product_id='$id'";

if ($connect->query($query) === TRUE) {
    echo json_encode(["success" => true, "message" => "Berhasil dihapus"]);
} else {
    echo json_encode(["success" => false, "message" => "Gagal: " . $connect->error]);
}
?>