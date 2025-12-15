<?php
include 'koneksi.php';

$cart_item_id = $_POST['cart_item_id'];

$query = "DELETE FROM cart_items WHERE cart_item_id='$cart_item_id'";

if ($connect->query($query) === TRUE) {
    echo json_encode(["success" => true, "message" => "Item dihapus"]);
} else {
    echo json_encode(["success" => false, "message" => "Gagal"]);
}
?>