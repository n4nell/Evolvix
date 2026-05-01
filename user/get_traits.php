<?php
include "../config.php";
$user_id = $_GET['user_id'];

$sql = "SELECT * FROM traits WHERE user_id = '$user_id'";
$result = mysqli_query($conn, $sql);
$row = mysqli_fetch_assoc($result);

echo json_encode([
    "ego" => (int)$row['ego'],
    "empathy" => (int)$row['empati'],
    "logic" => (int)$row['logika'],
    "impulsive" => (int)$row['impulsif'],
    "overthinking" => (int)$row['overthinking'],
    "focus" => (int)$row['fokus']
]);
?>