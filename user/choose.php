<?php
session_start();
include "../config.php";
header("Content-Type: application/json");

if (!isset($_POST['user_id'], $_POST['scenario_id'], $_POST['selected_option'])) {
    echo json_encode([
        "success" => false, 
        "message" => "Incomplete POST"
    ]);
    exit;
}

$user_id = (int)$_POST['user_id'];
$scenario_id = (int)$_POST['scenario_id'];
$selected_option = trim($_POST['selected_option']);

$stmt = $conn->prepare("SELECT sort_order FROM scenario_options WHERE scenario_id = ? AND option_text = ? LIMIT 1");
$stmt->bind_param("is", $scenario_id, $selected_option);
$stmt->execute();
$res = $stmt->get_result();
$opt = $res->fetch_assoc();

$score = $opt ? (21 - $opt['sort_order']) : 0;

$stmt = $conn->prepare("INSERT INTO user_answers (user_id, scenario_id, selected_option, score) VALUES (?, ?, ?, ?)");
$stmt->bind_param("iisi", $user_id, $scenario_id, $selected_option, $score);

if ($stmt->execute()) {
    echo json_encode(["success" => true]);
} else {
    echo json_encode([
        "success" => false, 
        "message" => $conn->error
    ]);
}
?>