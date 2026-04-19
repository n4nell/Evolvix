<?php
session_start();
include "../config.php";

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'user') {
    die("Access denied.");
}

$user_id = $_SESSION['id'];
$scenario_id = intval($_POST['scenario_id']);
$choice_id = intval($_POST['choice_id']);

mysqli_query($conn, "INSERT INTO user_choices (user_id, scenario_id, choice_id) VALUES ('$user_id','$scenario_id','$choice_id')");
echo "Choice saved successfully. Traits updated automatically.";
?>