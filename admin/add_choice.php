<?php
session_start();
include "../config.php";

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'admin') {
    die("Access denied.");
}

$scenario_id = intval($_POST['scenario_id']);
$text = mysqli_real_escape_string($conn, $_POST['text']);

$ego = floatval($_POST['ego_effect']);
$empati = floatval($_POST['empati_effect']);
$logika = floatval($_POST['logika_effect']);
$impulsif = floatval($_POST['impulsif_effect']);
$overthinking = floatval($_POST['overthinking_effect']);
$fokus = floatval($_POST['fokus_effect']);

mysqli_query($conn, "INSERT INTO choices 
(scenario_id, text, ego_effect, empati_effect, logika_effect, impulsif_effect, overthinking_effect, fokus_effect)
VALUES 
('$scenario_id','$text','$ego','$empati','$logika','$impulsif','$overthinking','$fokus')");

echo "Choice added successfully.";
?>