<?php
$conn = new mysqli("localhost", "root", "", "online_exam_db");
if ($conn->connect_error) {
    die("Database Connection Failed");
}
?>
