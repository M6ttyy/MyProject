<?php include 'db.php'; ?>

<!DOCTYPE html>
<html>
<head>
    <title>Browse Movies</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<nav>
    <a href="index.html">Home</a>
    <a href="browse.php">Browse Movies</a>
</nav>

<h1>Browse Movies</h1>

<div class="grid">
<?php
$sql = "SELECT * FROM movies";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {

    $imagePath = "Images/" . $row['image'];

        echo "<div class='card'>";

        echo "<img src='Images/" . $row['image'] . "' alt='" . $row['title'] . "'>";

        echo "<h2>" . $row['title'] . " (" . $row['year'] . ")</h2>"; 
        echo "<p><strong>Director:</strong> " . $row['Director'] . "</p>";
        echo "<p><strong>Runtime:</strong> " . $row['runtime'] . "</p>";
        echo "<p><strong>Genre:</strong> " . $row['genre'] . "</p>";
        echo "<p><strong>Rating:</strong> " . $row['rating'] . "/10</p>";

        echo "</div>";
    }
} else {
    echo "<p>No movies found.</p>";
}

$conn->close();
?>
</div>

</body>
</html>