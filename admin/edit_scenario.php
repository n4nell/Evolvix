<?php
include "../config.php";
header("Content-Type: application/json; charset=UTF-8");

$id = intval($_POST["id"] ?? 0);

$title = mysqli_real_escape_string($conn, $_POST["title"] ?? "");
$context = mysqli_real_escape_string($conn, $_POST["context"] ?? "");
$type = mysqli_real_escape_string($conn, $_POST["type"] ?? "");
$category = mysqli_real_escape_string($conn, $_POST["category"] ?? "");

$options = json_decode($_POST["options"] ?? "[]", true);

if ($id <= 0) {
    echo json_encode([
        "status"=>"error",
        "message"=>"Invalid ID"
    ]);
    exit;
}

mysqli_begin_transaction($conn);

try {

    $update = mysqli_query($conn,"
        UPDATE scenarios
        SET
            title='$title',
            context='$context',
            type='$type',
            category='$category'
        WHERE id=$id
    ");

    if(!$update){
        throw new Exception(mysqli_error($conn));
    }

    mysqli_query($conn,"DELETE FROM scenario_options WHERE scenario_id=$id");

    foreach($options as $i=>$opt){
        $opt = mysqli_real_escape_string($conn,$opt);

        mysqli_query($conn,"
            INSERT INTO scenario_options
            (scenario_id,option_text,sort_order)
            VALUES
            ($id,'$opt',$i)
        ");
    }

    mysqli_commit($conn);

    echo json_encode([
        "status"=>"success",
        "message"=>"updated"
    ]);

} catch(Exception $e){

    mysqli_rollback($conn);

    echo json_encode([
        "status"=>"error",
        "message"=>$e->getMessage()
    ]);
}
?>