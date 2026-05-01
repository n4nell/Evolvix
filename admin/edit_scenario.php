<?php
include "../config.php";

$id = intval($_POST['id']);
$title = mysqli_real_escape_string($conn, $_POST['title']);
$description = mysqli_real_escape_string($conn, $_POST['description']);

mysqli_query($conn, "
UPDATE scenarios
SET title='$title',
description='$description'
WHERE id=$id
");

$get = mysqli_query($conn, "
SELECT id FROM choices 
WHERE scenario_id=$id 
ORDER BY id ASC
");

$choices = [];
while ($row = mysqli_fetch_assoc($get)) {
    $choices[] = $row['id'];
}

if (isset($choices[0])) {

    $cid = $choices[0];

    $text1 = mysqli_real_escape_string($conn, $_POST['choice1_text']);

    $ego1 = intval($_POST['ego1']);
    $empati1 = intval($_POST['empati1']);
    $logika1 = intval($_POST['logika1']);
    $impulsif1 = intval($_POST['impulsif1']);
    $overthinking1 = intval($_POST['overthinking1']);
    $fokus1 = intval($_POST['fokus1']);

    mysqli_query($conn, "
    UPDATE choices SET
        text='$text1',
        ego_effect=$ego1,
        empati_effect=$empati1,
        logika_effect=$logika1,
        impulsif_effect=$impulsif1,
        overthinking_effect=$overthinking1,
        fokus_effect=$fokus1
    WHERE id=$cid
    ");
}

if (isset($choices[1])) {

    $cid = $choices[1];

    $text2 = mysqli_real_escape_string($conn, $_POST['choice2_text']);

    $ego2 = intval($_POST['ego2']);
    $empati2 = intval($_POST['empati2']);
    $logika2 = intval($_POST['logika2']);
    $impulsif2 = intval($_POST['impulsif2']);
    $overthinking2 = intval($_POST['overthinking2']);
    $fokus2 = intval($_POST['fokus2']);

    mysqli_query($conn, "
    UPDATE choices SET
        text='$text2',
        ego_effect=$ego2,
        empati_effect=$empati2,
        logika_effect=$logika2,
        impulsif_effect=$impulsif2,
        overthinking_effect=$overthinking2,
        fokus_effect=$fokus2
    WHERE id=$cid
    ");
}

echo "success";
?>