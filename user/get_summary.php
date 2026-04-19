<?php
session_start();
include "../config.php";

$user_id = $_SESSION['id'];
$result = mysqli_query($conn, "
    SELECT scenarios.title, choices.text 
    FROM user_choices
    JOIN scenarios ON user_choices.scenario_id = scenarios.id
    JOIN choices ON user_choices.choice_id = choices.id
    WHERE user_choices.user_id='$user_id'
");
$data = [];
while ($row = mysqli_fetch_assoc($result)) { $data[] = $row; }
echo json_encode($data);
?>