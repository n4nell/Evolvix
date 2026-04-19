<?php
session_start();
include "../config.php";

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$id = intval($_GET['id']);
mysqli_query($conn, "DELETE FROM scenarios WHERE id='$id'");
echo "Scenario deleted successfully.";
?>