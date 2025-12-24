<!DOCTYPE html>
<html>
<head>
    <title>Result</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <h2>Exam Result</h2>

    <div class="score-box">
    Score: <?php echo $_GET['score']; ?>
</div>

<div class="result-stats">
    <p><b>Total Questions:</b> <?php echo $_GET['total']; ?></p>
    <p><b>Questions Attempted:</b> <?php echo $_GET['attempted']; ?></p>
    <p><b>Wrong Answers:</b> <?php echo $_GET['wrong']; ?></p>
</div>
    <button onclick="location.href='exam_list.php'">Back to Exams</button>
    <button class="home-btn" onclick="location.href='index.php'">
        Home
    </button>
</div>

</body>
</html>
