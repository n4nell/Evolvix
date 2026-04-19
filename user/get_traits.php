<?php
session_start();
include "../config.php";

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'user') {
    die("Access denied.");
}

$user_id = $_SESSION['id'];
$result = mysqli_query($conn, "SELECT * FROM traits WHERE user_id='$user_id'");
$data = mysqli_fetch_assoc($result);
echo json_encode($data);
?>