<?php
require_once('DBconnect.php');
session_start();

if (
    isset($_POST['title']) &&
    isset($_POST['author']) &&
    isset($_POST['language']) &&
    isset($_POST['genre']) &&
    isset($_POST['description']) &&
    isset($_POST['condition'])
) {
    $title = $_POST['title'];
    $author = $_POST['author'];
    $language = $_POST['language'];
    $genre = $_POST['genre'];
    $description = $_POST['description'];
    $condition = $_POST['condition'];
    $sharerID = $_SESSION['UserID']; 

    $sql = "INSERT INTO book (Title, Author, Language, Genre, Description, `Condition`, SharerID) 
            VALUES ('$title', '$author', '$language', '$genre', '$description', '$condition', '$sharerID')";

    $result = mysqli_query($conn, $sql);
    echo "ran successfully";
    if (mysqli_affected_rows($conn)) {
        header("Location: home.php");
    } else {
        header("Location: add_book.php");
    }
}
?>