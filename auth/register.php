<?php
session_start();
include "../config.php";

$name = $_POST['name'];
$email = $_POST['email'];
$password = $_POST['password'];
$role = "user";

$checkname = $conn->prepare("SELECT id FROM users WHERE name=?");
$checkname->bind_param("s", $name);
$checkname->execute();
$checkname->store_result();
if ($checkname->num_rows > 0) { echo json_encode(["status"=>"error","message"=>"Name already used"]); exit(); }

$checkEmail = $conn->prepare("SELECT id FROM users WHERE email=?");
$checkEmail->bind_param("s", $email);
$checkEmail->execute();
$checkEmail->store_result();
if ($checkEmail->num_rows > 0) { echo json_encode(["status"=>"error","message"=>"Email already registered"]); exit(); }

$stmt = $conn->prepare("INSERT INTO users (name,email,password,role) VALUES (?,?,?,?)");
$stmt->bind_param("ssss", $name,$email,$password,$role);
$stmt->execute();
$user_id = $stmt->insert_id;

$trait_stmt = $conn->prepare("INSERT INTO traits (user_id, ego, empati, logika, impulsif, overthinking, fokus) VALUES (?,50,50,50,50,50,50)");
$trait_stmt->bind_param("i", $user_id);
$trait_stmt->execute();

echo json_encode(["status"=>"success","message"=>"Registration successful"]);
?>