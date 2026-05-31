<?php
include "../config.php";
header("Content-Type: application/json");

$title = mysqli_real_escape_string($conn, $_POST["title"] ?? "");
$context = mysqli_real_escape_string($conn, $_POST["context"] ?? "");
$type = mysqli_real_escape_string($conn, $_POST["type"] ?? "");
$category = mysqli_real_escape_string($conn, $_POST["category"] ?? "");

$options = json_decode($_POST["options"] ?? "[]", true);

if (!$title || !$context || !$type || !$category) {
    echo json_encode([
        "status"=>"error",
        "message"=>"Empty field"
    ]);
    exit;
}

mysqli_begin_transaction($conn);

try {

    $prefix = strtolower($category);

    $q = mysqli_query($conn,"
        SELECT question_code
        FROM scenarios
        WHERE category='$category'
        ORDER BY id DESC
        LIMIT 1
    ");

    $next = 1;

    if(mysqli_num_rows($q) > 0){
        $row = mysqli_fetch_assoc($q);
        preg_match('/(\d+)$/', $row["question_code"], $m);
        $next = intval($m[1]) + 1;
    }

    $questionCode = $prefix.$next;

    mysqli_query($conn,"
        INSERT INTO scenarios
        (question_code,title,context,type,category)
        VALUES
        ('$questionCode','$title','$context','$type','$category')
    ");

    $scenarioId = mysqli_insert_id($conn);

    if(!$scenarioId){
        throw new Exception("Scenario ID failed");
    }

    foreach($options as $i=>$opt){

        $opt = mysqli_real_escape_string($conn,$opt);

        mysqli_query($conn,"
            INSERT INTO scenario_options
            (scenario_id,option_text,sort_order)
            VALUES
            ($scenarioId,'$opt',$i)
        ");

        if(mysqli_error($conn)){
            throw new Exception(mysqli_error($conn));
        }
    }

    mysqli_commit($conn);

    echo json_encode([
        "status"=>"success",
        "question_code"=>$questionCode,
        "scenario_id"=>$scenarioId
    ]);

} catch(Exception $e){

    mysqli_rollback($conn);

    echo json_encode([
        "status"=>"error",
        "message"=>$e->getMessage()
    ]);
}
?>