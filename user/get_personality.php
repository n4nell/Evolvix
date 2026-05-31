<?php
include "../config.php";
header("Content-Type: application/json");

$user_id = $_GET['user_id'] ?? 0;

$stmt = $conn->prepare("SELECT mbti_code, personality, archetype, personality_paragraph, social_type, career, relationship, weakness, hobby, self_improvement, recommendations FROM personality_results WHERE user_id = ? ORDER BY created_at DESC LIMIT 1");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$res = $stmt->get_result();

echo json_encode($res->fetch_assoc() ?: null);
?>