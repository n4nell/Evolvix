<?php
include "../config.php";

$scenario_id = intval($_POST['scenario_id']);
$text = mysqli_real_escape_string($conn, $_POST['text']);

$ego = intval($_POST['ego_effect']);
$empati = intval($_POST['empati_effect']);
$logika = intval($_POST['logika_effect']);
$impulsif = intval($_POST['impulsif_effect']);
$overthinking = intval($_POST['overthinking_effect']);
$fokus = intval($_POST['fokus_effect']);

mysqli_query($conn, "
INSERT INTO choices(
scenario_id,text,
ego_effect,empati_effect,logika_effect,
impulsif_effect,overthinking_effect,fokus_effect
)
VALUES(
'$scenario_id','$text',
'$ego','$empati','$logika',
'$impulsif','$overthinking','$fokus'
)
");

echo "success";
?>