<?php
include "../config.php";
header("Content-Type: application/json");

$id = (int)$_GET['id'];

$sql = "SELECT s.title, s.context AS description, ua.selected_option AS choice_text, ua.score 
        FROM user_answers ua 
        JOIN scenarios s ON ua.scenario_id = s.id 
        WHERE ua.id = $id 
        LIMIT 1";

$r = mysqli_query($conn, $sql);

echo json_encode(mysqli_fetch_assoc($r));
?>