<?php
session_start();
include "db.php";

$student_id = $_SESSION['student_id'];
$exam_id = $_POST['exam_id'];
$answers = $_POST['ans'] ?? [];
$total_questions = $_POST['total_questions'];

$attempted = count($answers);
$correct = 0;

$conn->begin_transaction();

try {
    $conn->query("INSERT INTO submissions (student_id, exam_id) VALUES ($student_id, $exam_id)");

    foreach ($answers as $qid => $ans) {
        $res = $conn->query("SELECT correct_option FROM questions WHERE question_id=$qid");
        $row = $res->fetch_assoc();
        if ($row['correct_option'] == $ans) {
            $correct++;
        }
    }

    $wrong = $attempted - $correct;

    $conn->query("INSERT INTO results (student_id, exam_id, score)
                  VALUES ($student_id, $exam_id, $correct)");

    $conn->commit();

    header("Location: result.php?score=$correct&total=$total_questions&attempted=$attempted&wrong=$wrong");

} catch (Exception $e) {
    $conn->rollback();
    echo "Submission Failed";
}
?>
