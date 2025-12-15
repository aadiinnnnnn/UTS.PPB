<?php
include 'koneksi.php';

$user_id = $_POST['user_id'];

$query = "SELECT c.cart_item_id, c.quantity, p.product_id, p.name, p.price, p.image_url 
          FROM cart_items c 
          JOIN products p ON c.product_id = p.product_id 
          WHERE c.user_id = '$user_id'";

$result = $connect->query($query);
$cart = array();

while($row = $result->fetch_assoc()) {
    $cart[] = $row;
}

echo json_encode($cart);
?>