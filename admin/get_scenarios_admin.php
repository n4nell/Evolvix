<?php
include "../config.php";

$data = array();

$search = isset($_GET['search']) ? $_GET['search'] : '';
$search = mysqli_real_escape_string($conn, $search);

if ($search == '') {

    $query = mysqli_query($conn,"
    SELECT *
    FROM scenarios
    ORDER BY id DESC
    ");

} else {

    $query = mysqli_query($conn,"
    SELECT *
    FROM scenarios
    WHERE title LIKE '%$search%'
    OR description LIKE '%$search%'
    ORDER BY id DESC
    ");
}

while($row = mysqli_fetch_assoc($query)){
    $data[] = $row;
}

echo json_encode($data);
?>