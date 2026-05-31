<?php
include "../config.php";
header("Content-Type: application/json");

$id = intval($_POST["id"] ?? 0);

if (!$id) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid ID"
    ]);
    exit;
}

mysqli_begin_transaction($conn);

try {

    mysqli_query($conn, "
        DELETE FROM scenario_options
        WHERE scenario_id = $id
    ");

    mysqli_query($conn, "
        DELETE FROM scenarios
        WHERE id = $id
    ");

    if (mysqli_affected_rows($conn) <= 0) {
        throw new Exception("Scenario not found");
    }

    mysqli_commit($conn);

    echo json_encode([
        "status" => "success",
        "message" => "Deleted"
    ]);

} catch (Exception $e) {

    mysqli_rollback($conn);

    echo json_encode([
        "status" => "error",
        "message" => $e->getMessage()
    ]);
}
?>