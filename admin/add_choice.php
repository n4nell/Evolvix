    <?php
    include "../config.php";
    header('Content-Type: application/json');

    $title = mysqli_real_escape_string($conn, $_POST['title'] ?? '');
    $context = mysqli_real_escape_string($conn, $_POST['context'] ?? '');
    $type = mysqli_real_escape_string($conn, $_POST['type'] ?? '');
    $category = mysqli_real_escape_string($conn, $_POST['category'] ?? '');

    if (!$title || !$context || !$type) {
        echo json_encode([
            "status"=>"error",
            "message"=>"Empty field"
        ]);
        exit;
    }

    mysqli_query($conn,"
    INSERT INTO scenarios(title, context, type, category)
    VALUES('$title','$context','$type','$category')
    ");

    $scenarioId = mysqli_insert_id($conn);

    $options = json_decode($_POST['options'] ?? '[]', true);

    foreach ($options as $index => $opt) {
        $opt = mysqli_real_escape_string($conn, $opt);

        mysqli_query($conn,"
        INSERT INTO scenario_options
        (scenario_id, option_text, sort_order)
        VALUES($scenarioId,'$opt',$index)
        ");
    }

    echo json_encode([
        "status"=>"success",
        "message"=>"created"
    ]);
    ?>