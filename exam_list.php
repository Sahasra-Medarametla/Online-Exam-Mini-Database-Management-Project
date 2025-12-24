<?php
session_start();
include "db.php";
$result = $conn->query("SELECT * FROM exams");
?>

<!DOCTYPE html>
<html>
<head>
    <title>Exams</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <h2>Available Exams</h2>

    <?php
    while ($row = $result->fetch_assoc()) {
        echo "<div class='exam-card'>
                <h3>".$row['exam_name']."</h3>
                <button onclick=\"location.href='exam.php?exam_id=".$row['exam_id']."'\">Start</button>
              </div>";
    }
    ?>
    <button class="home-btn" onclick="location.href='index.php'">Back To Home</button>

</div>

</body>
</html>
