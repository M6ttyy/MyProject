<?php 
include 'db.php'; 
include 'functions.php';

?>

<!DOCTYPE html>
<html>
<head>
    <title>Browse Movies</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<nav class="navbar">
    <div class="nav-left">
    <h2 class="logo">🎬 My top 10 curated film picks</h2>
    </div>

    <div class="nav-right">
    <a href="index.html">Home</a>
    <a href="browse.php">Browse</a>
    </div>
</nav>

<h1 class="page-title">My favourite films</h1>

<div class="filter-bar">
    <a href="browse.php">All</a>
    <a href="browse.php?genre=Action">Action</a>
    <a href="browse.php?genre=Drama">Drama</a>
    <a href="browse.php?genre=Romance">Romance</a>
    <a href="browse.php?genre=Horror">Horror</a>
</div>

<div class="grid">
<?php
$genre = isset($_GET['genre']) ? $_GET['genre'] : null;

if ($genre) {
    $sql = "SELECT * FROM movies WHERE genre LIKE '%$genre%'";
} else {
    $sql = "SELECT * FROM movies";
}
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {

    $imagePath = "Images/" . $row['image'];

    echo "<a href='movie.php?id=" . $row['id'] . "' class='card-link'>";

        echo "<div class='card'>";

            echo "<img src='$imagePath' alt='" . $row['title'] . "'>";

            echo "<h2>" . $row['title'] . " (" . $row['year'] . ")</h2>"; 
            echo "<p><strong>Director:</strong> " . $row['Director'] . "</p>";
            echo "<p><strong>Runtime:</strong> " . $row['runtime'] . "</p>";
            echo "<p><strong>Genre:</strong> " . $row['genre'] . "</p>";

            echo "<p class='stars'>" . getStars($row['rating']) . "</p>";

        echo "</div>";

    echo "</a>";
}
    }
 else {
    echo "<p>No movies found.</p>";
}

$conn->close();
?>
</div>

</body>

<script>
    window.addEventListener("scroll", function() {
    const nav = document.querySelector(".navbar");
    nav.classList.toggle("scrolled", window.scrollY > 50);
    });
</script>

</html>