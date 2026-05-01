<?php
include "../config.php";

header('Content-Type: application/json');

$scenarios = [];

$result = mysqli_query($conn, "SELECT * FROM scenarios");

while ($row = mysqli_fetch_assoc($result)) {

    $scenario_id = $row['id'];

    $choices = [];

    $res2 = mysqli_query($conn,
        "SELECT * FROM choices WHERE scenario_id = $scenario_id"
    );

    while ($c = mysqli_fetch_assoc($res2)) {
        $choices[] = $c;
    }

    $row['choices'] = $choices;

    $scenarios[] = $row;
}

echo json_encode($scenarios);
?>