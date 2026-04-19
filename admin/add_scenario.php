<?php
session_start();
include "../config.php";

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$title = mysqli_real_escape_string($conn, $_POST['title']);
$description = mysqli_real_escape_string($conn, $_POST['description']);

mysqli_query($conn, "INSERT INTO scenarios (title, description) VALUES ('$title','$description')");
echo "Scenario added successfully.";
?>