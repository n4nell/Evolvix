<?php
include "../config.php";

$title = trim($_POST['title']);
$description = trim($_POST['description']);

if ($title == '' || $description == '') {
    die("");
}

$title = mysqli_real_escape_string($conn, $title);
$description = mysqli_real_escape_string($conn, $description);

mysqli_query($conn, "
INSERT INTO scenarios (title, description)
VALUES ('$title','$description')
");

echo mysqli_insert_id($conn);
?>