<?php
include "../config.php";
header("Content-Type: application/json; charset=UTF-8");

error_reporting(0); 

$id = isset($_GET["id"]) ? intval($_GET["id"]) : 0;
$category = $_GET["category"] ?? "";

if ($id > 0) {

    $scenarioRes = mysqli_query($conn, "SELECT * FROM scenarios WHERE id=$id");
    $scenario = mysqli_fetch_assoc($scenarioRes);

    if (!$scenario) {
        echo json_encode([
            "status" => "error",
            "message" => "Scenario not found"
        ]);
        exit;
    }

    $optionsRes = mysqli_query($conn, "
        SELECT * FROM scenario_options
        WHERE scenario_id=$id
        ORDER BY sort_order ASC
    ");

    $options = [];

    while ($row = mysqli_fetch_assoc($optionsRes)) {
        $options[] = [
            "id" => $row["id"],
            "text" => $row["option_text"]
        ];
    }

    echo json_encode([
        "status" => "success",
        "data" => [
            "id" => $scenario["id"],
            "title" => $scenario["title"],
            "category" => $scenario["category"],
            "type" => $scenario["type"],
            "context" => $scenario["context"],
            "options" => $options
        ]
    ]);
    exit;
}

if (!empty($category)) {

    $result = mysqli_query($conn, "
        SELECT * FROM scenarios
        WHERE category='$category'
        ORDER BY id DESC
    ");

    $data = [];

    while ($row = mysqli_fetch_assoc($result)) {
        $data[] = $row;
    }

    echo json_encode([
        "status" => "success",
        "data" => $data
    ]);
    exit;
}

echo json_encode([
    "status" => "error",
    "message" => "Missing id or category"
]);