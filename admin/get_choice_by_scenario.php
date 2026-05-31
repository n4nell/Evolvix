<?php
include "../config.php";
header('Content-Type: application/json');

$id = intval($_GET['id']);

if (!$id) {
  echo json_encode([
    "status" => "error",
    "message" => "Invalid ID"
  ]);
  exit;
}

$scenario = mysqli_fetch_assoc(mysqli_query($conn,
  "SELECT * FROM scenarios WHERE id=$id"
));

$options = [];
$res = mysqli_query($conn,
  "SELECT * FROM scenario_options WHERE scenario_id=$id ORDER BY sort_order ASC"
);

while ($row = mysqli_fetch_assoc($res)) {
  $options[] = $row;
}

echo json_encode([
  "status" => "success",
  "data" => [
    "scenario" => $scenario,
    "options" => $options
  ]
]);