<?php
session_start();
include "../config.php";

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$id = intval($_POST['id']);
$title = mysqli_real_escape_string($conn, $_POST['title']);
$description = mysqli_real_escape_string($conn, $_POST['description']);

mysqli_query($conn, "UPDATE scenarios SET title='$title', description='$description' WHERE id='$id'");
echo "Scenario updated successfully.";
?>