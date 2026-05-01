<?php
include "../config.php";

$id = intval($_POST['id']);

$data = array();

$query = mysqli_query($conn,"
SELECT *
FROM choices
WHERE scenario_id='$id'
ORDER BY id ASC
");

while($row = mysqli_fetch_assoc($query)){
    $data[] = $row;
}

echo json_encode($data);
?>