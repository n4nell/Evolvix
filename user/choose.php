<?php
session_start();
include "../config.php";

header('Content-Type: application/json');

if (!isset($_POST['user_id']) || !isset($_POST['scenario_id']) || !isset($_POST['choice_id'])) {
    echo json_encode([
        "success" => false,
        "message" => "Data POST tidak lengkap"
    ]);
    exit;
}

$user_id = (int)$_POST['user_id'];
$scenario_id = (int)$_POST['scenario_id'];
$choice_id = (int)$_POST['choice_id'];

if ($user_id <= 0) {
    echo json_encode([
        "success" => false, 
        "message" => "User ID tidak valid"
    ]);
    exit;
}

$stmt = $conn->prepare("INSERT INTO user_choices (user_id, scenario_id, choice_id) VALUES (?, ?, ?)");
$stmt->bind_param("iii", $user_id, $scenario_id, $choice_id);

if ($stmt->execute()) {
    echo json_encode([
        "success" => true,
        "message" => "Pilihan disimpan dan trait diperbarui!"
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Gagal menyimpan: " . $conn->error
    ]);
}
?>