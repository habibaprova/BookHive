<?php
require_once('../DBconnect.php');
session_start();

if (!isset($_SESSION['UserID'])) {
    header("Location: ../index.php");
    exit();
}

$userID = (int)$_SESSION['UserID'];

// Fetch all books with credit offers excluding user's own books and already sold books
$query = "
SELECT b.BookID, b.Title, b.Author, b.Genre, b.Rating, u.Name AS Owner, b.CreditPrice
FROM book b
JOIN user u ON b.SharerID = u.UserID
WHERE b.CreditPrice > 0
  AND b.SharerID != $userID
ORDER BY b.BookID ASC
";

$result = mysqli_query($conn, $query);
?>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Credit Offers - BookHive</title>
<link rel="stylesheet" href="../style.css">
<style>
/* Table styling */
table {
    width: 90%;
    margin: 30px auto;
    border-collapse: collapse;
    border-radius: 15px;
    font-family: Arial, sans-serif;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

th, td {
    padding: 12px 15px;
    border: 1px solid #ddd;
    text-align: center;
}

th {
    background-color: #26110D;
    color: #ffffff;
    text-transform: uppercase;
    letter-spacing: 0.05em;
}

tr{
    background-color:#4C231A;
    color: white;
}


/* Hover effect */
tr:hover {
    background-color:rgba(134, 55, 55, 0.75); /* soft highlight */
    transition: background-color 0.3s ease;
}

/* Credit styling */
td.credit {
    color: Gold; /* gold-like color */
    font-weight: bold;
}

/* Book link styling */
a.book_link {
    text-decoration: none;
    color: Gold;
    font-weight: bold;
}

a.book_link:hover {
    text-decoration: underline;
    color: #673a3a;
}

/* Button styling */
.btn {
    padding: 6px 12px;
    background-color:Gold;
    color: black;
    text-decoration: none;
    border-radius: 5px;
    cursor: pointer;
    border: none;
    transition: background-color 0.3s ease;
}

.btn:hover {
    background-color: #673a3a;
}
</style>

</head>
<body>
<header>
<nav>
    <div class="nav_logo">
        <a href="../home.php"><img src="../BookHive_Logo_Woody.png" alt="BookHive"></a>
    </div>
    <ul class="nav_link">
        <li><a href="../home.php">Home</a></li>
        <li><a href="../exchange/exchange.php">Exchanges</a></li>
        <li><a href="dashboard.php">Dashboard</a></li>
        <li><a href="credit_offers.php">Credit Offers</a></li>
    </ul>
</nav>
</header>

<main>
<h1 style="text-align:center; margin-top:30px;">Credit Offers</h1>

<?php if(mysqli_num_rows($result) > 0): ?>
<table>
    <thead>
        <tr>
            <th>Book Name</th>
            <th>Author</th>
            <th>Genre</th>
            <th>Rating</th>
            <th>Owner</th>
            <th>Credit Price</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
    <?php while($row = mysqli_fetch_assoc($result)): ?>
        <tr>
            <td>
                <a class="book_link" href="../book/book_profile.php?BookID=<?php echo $row['BookID']; ?>">
                    <?php echo htmlspecialchars($row['Title']); ?>
                </a>
            </td>
            <td><?php echo htmlspecialchars($row['Author']); ?></td>
            <td><?php echo htmlspecialchars($row['Genre']); ?></td>
            <td><?php echo $row['Rating'] ?? 'N/A'; ?></td>
            <td><?php echo htmlspecialchars($row['Owner']); ?></td>
            <td class="credit"><?php echo $row['CreditPrice']; ?> credits</td>
            <td>
                <form method="post" action="buy_credit_form.php">
                    <input type="hidden" name="BookID" value="<?php echo $row['BookID']; ?>">
                    <input type="submit" class="btn" value="Buy with Credits">
                </form>
            </td>
        </tr>
    <?php endwhile; ?>
    </tbody>
</table>
<?php else: ?>
    <p style="text-align:center; margin-top:50px;">No credit offers available at the moment.</p>
<?php endif; ?>
</main>
</body>
</html>
