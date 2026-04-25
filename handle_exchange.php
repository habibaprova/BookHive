<?php
require_once('../DBconnect.php');
session_start();

if (!isset($_SESSION['UserID'])) {
    header("Location: ../index.php");
    exit();
}

$currentUserID = $_SESSION['UserID'];

// ------------------------------------------------------------
// Case 1: Handle Confirm / Cancel request (from requests.php)
// ------------------------------------------------------------
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['ExID'], $_POST['action'])) {
    $ExID = intval($_POST['ExID']);
    $action = $_POST['action'];

    // Ensure this user is the owner of the exchange request
    $checkSQL = "SELECT User1ID, Book1ID, Book2ID FROM exchange WHERE ExID = $ExID";
    $checkRes = mysqli_query($conn, $checkSQL);

    if ($checkRes && mysqli_num_rows($checkRes) > 0) {
        $row = mysqli_fetch_assoc($checkRes);

        if ($row['User1ID'] != $currentUserID) {
            $_SESSION['msg'] = "You are not allowed to update this request.";
            header("Location: requests.php");
            exit();
        }

        $Book1ID = $row['Book1ID'];
        $Book2ID = $row['Book2ID'];

        // Apply action
        if ($action === 'confirm') {
            $sql = "UPDATE exchange 
                    SET Pending = 0, Completed = 1 
                    WHERE ExID = $ExID";
            mysqli_query($conn, $sql);

            // Lock both books into this confirmed exchange
            mysqli_query($conn, "UPDATE book SET ExID = $ExID WHERE BookID IN ($Book1ID, $Book2ID)");

            $_SESSION['msg'] = "Request confirmed.";

        } elseif ($action === 'cancel') {
            $sql = "UPDATE exchange 
                    SET Pending = 0, Canceled = 1, Completed = 0
                    WHERE ExID = $ExID";
            mysqli_query($conn, $sql);

            // Free the books so they can be requested again
            mysqli_query($conn, "UPDATE book SET ExID = NULL WHERE ExID = $ExID");

            $_SESSION['msg'] = "Request canceled.";

        } else {
            $_SESSION['msg'] = "Invalid action.";
            header("Location: requests.php");
            exit();
        }

    } else {
        $_SESSION['msg'] = "Exchange not found.";
    }

    header("Location: requests.php");
    exit();
}

// ------------------------------------------------------------
// Case 2: Handle creating a new request (from exchange.php form)
// ------------------------------------------------------------
if ($_SERVER['REQUEST_METHOD'] === 'POST' &&
    isset($_POST['Book1ID'], $_POST['User1ID'], $_POST['Book2ID'], $_POST['StartDate'], $_POST['EndDate'])) {

    $Book1ID = intval($_POST['Book1ID']); // Book user wants
    $User1ID = intval($_POST['User1ID']); // Owner of Book1
    $Book2ID = intval($_POST['Book2ID']); // Book requester offers
    $User2ID = $currentUserID;             // The requester
    $StartDate = mysqli_real_escape_string($conn, $_POST['StartDate']);
    $EndDate = mysqli_real_escape_string($conn, $_POST['EndDate']);

    $insertSQL = "INSERT INTO exchange 
                  (Book1ID, User1ID, Book2ID, User2ID, Start_Date, End_Date, Pending, Completed, Canceled) 
                  VALUES 
                  ($Book1ID, $User1ID, $Book2ID, $User2ID, '$StartDate', '$EndDate', 1, 0, 0)";

    if (mysqli_query($conn, $insertSQL)) {
        $ExID = mysqli_insert_id($conn);

        // Lock both books into this pending request
        mysqli_query($conn, "UPDATE book SET ExID = $ExID WHERE BookID IN ($Book1ID, $Book2ID)");

        $_SESSION['msg'] = "Exchange request sent successfully!";
    } else {
        $_SESSION['msg'] = "Failed to create exchange request: " . mysqli_error($conn);
    }

    header("Location: exchange.php");
    exit();
}

// ------------------------------------------------------------
// Fallback: Invalid request
// ------------------------------------------------------------
$_SESSION['msg'] = "Invalid request.";
header("Location: exchange.php");
exit();
?>