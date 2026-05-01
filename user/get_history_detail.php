<?php
include "../config.php";

$history_id = $_GET['id'];

$query = "
SELECT 
    s.title,
    s.description,

    c.text AS choice_text,
    c.ego_effect,
    c.empati_effect,
    c.logika_effect,
    c.impulsif_effect,
    c.overthinking_effect,
    c.fokus_effect,

    c1.text AS choice_1,
    c2.text AS choice_2

FROM user_choices uc

JOIN scenarios s ON uc.scenario_id = s.id
JOIN choices c ON uc.choice_id = c.id

JOIN choices c1 ON c1.scenario_id = s.id
AND c1.id = (
    SELECT MIN(id) FROM choices WHERE scenario_id = s.id
)

JOIN choices c2 ON c2.scenario_id = s.id
AND c2.id = (
    SELECT MAX(id) FROM choices WHERE scenario_id = s.id
)

WHERE uc.id = '$history_id'
LIMIT 1
";

$result = mysqli_query($conn, $query);

echo json_encode(mysqli_fetch_assoc($result));
?>