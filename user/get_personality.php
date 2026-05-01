<?php
session_start();
include "../config.php";

$user_id = isset($_SESSION['id']) ? $_SESSION['id'] : $_GET['user_id'];

if (!$user_id) {
    die(json_encode([
        "status" => "error",
        "message" => "User ID not found."
    ]));
}

$query = "SELECT u.name, u.xp, u.level, p.personality 
          FROM users u
          JOIN personality_type p ON u.name = p.name 
          WHERE u.id = '$user_id'";

$result = mysqli_query($conn, $query);
$user = mysqli_fetch_assoc($result);

if ($user) {
    echo json_encode([
        "status" => "success",
        "name" => $user['name'],
        "xp" => (int)$user['xp'],
        "level" => (int)$user['level'],
        "personality" => $user['personality']
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "User data not found."
    ]);
}
?>