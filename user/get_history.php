<?php
include "../config.php";
header("Content-Type: application/json");

$user_id = isset($_GET['user_id']) ? (int)$_GET['user_id'] : 0;
if ($user_id === 0) { echo json_encode([]); exit; }

$stmt = $conn->prepare("
    SELECT id, mbti_code, personality, archetype, personality_paragraph,
           social_type, career, relationship, weakness, hobby, 
           self_improvement, recommendations, created_at
    FROM personality_results
    WHERE user_id = ?
    ORDER BY created_at DESC
");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$data = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
echo json_encode($data);
?>