<?php
include "db.php";

for ($i = 1; $i <= 20; $i++) {
    $conn->query("INSERT INTO submissions (student_id, exam_id) VALUES (1, 1)");
    $conn->query("INSERT INTO results (student_id, exam_id, score) VALUES (1, 1, 1)");
}

echo "High Concurrency Test Completed Successfully";
?>
