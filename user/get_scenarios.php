<?php
ini_set('display_errors', 0);
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: *");

function jsonError($msg, $code = 500) {
    http_response_code($code);
    echo json_encode(["status" => "error", "message" => $msg, "data" => []]);
    exit;
}

include "../config.php";

if (!isset($conn) || $conn->connect_error) {
    jsonError("DB gagal: " . ($conn->connect_error ?? "conn not set"));
}

$category = $_GET['category'] ?? '';
if ($category === '') jsonError("Category kosong", 400);

$sql = "
SELECT
    s.id as scenario_id,
    s.title,
    s.context,
    s.type,
    s.min_label,
    s.max_label,
    o.id as option_id,
    o.option_text,
    o.threshold,
    o.sort_order
FROM scenarios s
LEFT JOIN scenario_options o ON s.id = o.scenario_id
WHERE s.category = ?
ORDER BY s.id, o.sort_order
";

$stmt = $conn->prepare($sql);
if (!$stmt) jsonError("Prepare failed: " . $conn->error);

$stmt->bind_param("s", $category);
$stmt->execute();
$result = $stmt->get_result();

$scenarios = [];
while ($row = $result->fetch_assoc()) {
    $id = $row['scenario_id'];
    if (!isset($scenarios[$id])) {
        $scenarios[$id] = [
            "id"        => $id,
            "title"     => $row['title'],
            "context"   => $row['context'],
            "type"      => $row['type'],       
            "min_label" => $row['min_label'],  
            "max_label" => $row['max_label'],  
            "choices"   => []
        ];
    }
    if ($row['option_id']) {
        $text = trim($row['option_text'] ?? '') !== ''
            ? $row['option_text']
            : ($row['threshold'] ?? 'Pilihan');

        $scenarios[$id]["choices"][] = [
            "id"    => $row['option_id'],
            "text"  => $text,
            "score" => (int)$row['sort_order'] * 10
        ];
    }
}

echo json_encode([
    "status" => "success",
    "data"   => array_values($scenarios)
]);