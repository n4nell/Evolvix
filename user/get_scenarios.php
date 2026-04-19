<?php
session_start();
include "../config.php";

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'user') {
    die("Access denied.");
}

$result = mysqli_query($conn, "SELECT * FROM scenarios");
$data = [];
while ($row = mysqli_fetch_assoc($result)) { $data[] = $row; }
echo json_encode($data);
?>