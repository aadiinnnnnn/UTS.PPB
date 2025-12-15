<?php
include 'koneksi.php';

$user_id = $_POST['user_id'];
$product_id = $_POST['product_id'];

// Cek apakah produk sudah ada di keranjang user ini?
$check = "SELECT * FROM cart_items WHERE user_id='$user_id' AND product_id='$product_id'";
$result = $connect->query($check);

if ($result->num_rows > 0) {
    // Jika ada, update quantity +1
    $query = "UPDATE cart_items SET quantity = quantity + 1 WHERE user_id='$user_id' AND product_id='$product_id'";
} else {
    // Jika belum, insert baru
    $query = "INSERT INTO cart_items (user_id, product_id, quantity) VALUES ('$user_id', '$product_id', 1)";
}

if ($connect->query($query) === TRUE) {
    echo json_encode(["success" => true, "message" => "Berhasil masuk keranjang"]);
} else {
    echo json_encode(["success" => false, "message" => "Gagal: " . $connect->error]);
}
?>