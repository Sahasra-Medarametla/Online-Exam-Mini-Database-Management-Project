<?php
session_start();
include "db.php";

if (isset($_POST['login'])) {
    $email = $_POST['email'];
    $password = $_POST['password'];

    $q = "SELECT * FROM students WHERE email='$email' AND password='$password'";
    $res = $conn->query($q);

    if ($res->num_rows == 1) {
        $row = $res->fetch_assoc();
        $_SESSION['student_id'] = $row['student_id'];
        header("Location: exam_list.php");
    } else {
        $error = "Invalid Login Credentials";
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <h2>Student Login</h2>

    <?php if(isset($error)) echo "<p style='color:red'>$error</p>"; ?>

    <form method="post">
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <button name="login">Login</button>
    </form>
    <button class="home-btn" onclick="location.href='index.php'">Back To Home</button>

</div>

</body>
</html>
