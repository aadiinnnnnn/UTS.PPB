<?php
include 'koneksi.php';

$query = "SELECT * FROM products";
$result = $connect->query($query);

$data = array();

while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
?>