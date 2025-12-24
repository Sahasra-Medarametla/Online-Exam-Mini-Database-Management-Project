<?php
session_start();
include "db.php";

$exam_id = $_GET['exam_id'];
$q = $conn->query("SELECT * FROM questions WHERE exam_id=$exam_id");
$total_questions = $q->num_rows;
?>

<!DOCTYPE html>
<html>
<head>
    <title>Exam</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container exam-container">
    <h2>Online Examination</h2>

    <form method="post" action="submit_exam.php">
        <input type="hidden" name="exam_id" value="<?php echo $exam_id; ?>">
        <input type="hidden" name="total_questions" value="<?php echo $total_questions; ?>">

        <?php
       $i = 1;
while ($row = $q->fetch_assoc()) {

    echo "<div class='question'>$i. {$row['question_text']}</div>";

    echo "<table class='options-table'>";

    echo "<tr>
            <td>
              <input type='radio' name='ans[{$row['question_id']}]' value='A'>
            </td>
            <td>{$row['option_a']}</td>
          </tr>";

    echo "<tr>
            <td>
              <input type='radio' name='ans[{$row['question_id']}]' value='B'>
            </td>
            <td>{$row['option_b']}</td>
          </tr>";

    echo "<tr>
            <td>
              <input type='radio' name='ans[{$row['question_id']}]' value='C'>
            </td>
            <td>{$row['option_c']}</td>
          </tr>";

    echo "<tr>
            <td>
              <input type='radio' name='ans[{$row['question_id']}]' value='D'>
            </td>
            <td>{$row['option_d']}</td>
          </tr>";

    echo "</table>";

    $i++;
}



        ?>

        <button type="submit">Submit Exam</button>
    </form>

    <button class="home-btn" onclick="location.href='index.php'">Home</button>
</div>

</body>
</html>
