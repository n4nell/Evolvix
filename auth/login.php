<?php
session_start();
include "../config.php";

$name = trim($_POST['name']);
$password = trim($_POST['password']);

$stmt = $conn->prepare("
    SELECT id,name,email,role,is_assessed 
    FROM users 
    WHERE name=? AND password=?
    LIMIT 1
");

$stmt->bind_param("ss", $name, $password);
$stmt->execute();

$result = $stmt->get_result();

if($result->num_rows > 0){

    $user = $result->fetch_assoc();

    echo json_encode([
        "status"=>"success",
        "id"=>$user['id'],
        "name"=>$user['name'],
        "email"=>$user['email'],
        "role"=>$user['role'],
        "is_assessed"=>$user['is_assessed']
    ]);

}else{

    echo json_encode([
        "status"=>"error",
        "message"=>"Invalid login"
    ]);
}
?>