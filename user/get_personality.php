<?php
session_start();
include "../config.php";

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'user') {
    die(json_encode([
        "status" => "error",
        "message" => "Access denied."
    ]));
}

$user_id = $_SESSION['id'];

$result = mysqli_query($conn, "
    SELECT t.*, p.personality
    FROM traits t
    JOIN personality_type p ON p.name = (SELECT name FROM users WHERE id = $user_id)
    WHERE t.user_id = $user_id
");

$data = mysqli_fetch_assoc($result);

echo json_encode([
    "status" => "success",
    "traits" => $data
]);
?>