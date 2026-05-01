<?php
include "../config.php";

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    exit("restricted_access");
}

$id = intval($_POST['id'] ?? 0); 

if ($id <= 0) {
    exit("invalid_id"); 
}

mysqli_begin_transaction($conn);

$del1 = mysqli_query($conn, "DELETE FROM choices WHERE scenario_id = $id");
$del2 = mysqli_query($conn, "DELETE FROM scenarios WHERE id = $id");

if ($del1 && $del2) {
    mysqli_commit($conn);
    echo "success";
} else {
    mysqli_rollback($conn);
    echo "error_database"; 
}
?>