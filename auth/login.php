<?php
session_start();
include "../config.php";

$name = $_POST['name'];
$password = $_POST['password'];

$stmt = $conn->prepare("SELECT * FROM users WHERE name=? AND password=?");
$stmt->bind_param("ss", $name, $password);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();

if ($user) {
    $_SESSION['id'] = $user['id'];
    $_SESSION['name'] = $user['name'];
    $_SESSION['email'] = $user['email'];
    $_SESSION['role'] = $user['role'];
    $_SESSION['is_assessed'] = $user['is_assessed'];

    echo json_encode(["status"=>"success", "is_assessed"=>$user['is_assessed']]);
} else {
    echo json_encode(["status"=>"error", "message"=>"Invalid name or password"]);
}
?>