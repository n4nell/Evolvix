<?php
include "../config.php";

$user_id = $_GET['user_id'];

$sql = "SELECT uc.id, s.title, DATE_FORMAT(uc.date, '%b %d, %Y') as date 
        FROM user_choices uc 
        JOIN scenarios s ON uc.scenario_id = s.id 
        WHERE uc.user_id = '$user_id' 
        ORDER BY uc.date DESC";

$result = mysqli_query($conn, $sql);
$history = [];

while($row = mysqli_fetch_assoc($result)) {
    $history[] = $row;
}

echo json_encode($history);
?>