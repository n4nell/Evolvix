<?php
header('Content-Type: application/json');
session_start();
include "../config.php";

$user_id = $_SESSION['id'] ?? $_GET['user_id'] ?? null;

if (!$user_id) {
    echo json_encode(["status"=>"error","message"=>"User not found"]);
    exit;
}

$query = "
SELECT 
    u.id,
    u.name,
    u.email,
    p.personality,
    p.mbti_code
FROM users u
JOIN personality_type p ON u.id = p.user_id
WHERE u.id = '$user_id'
";

$result = mysqli_query($conn, $query);
$user = mysqli_fetch_assoc($result);

if ($user) {
    echo json_encode([
        "status" => "success",
        "name" => $user['name'],
        "email" => $user['email'],
        "personality" => $user['personality'],
        "mbti_code" => $user['mbti_code']
    ]);
} else {
    echo json_encode(["status" => "error"]);
}
?>