<?php
include 'db.php';
include 'functions.php';

$id = $_GET['id'];

$sql = "SELECT * FROM movies WHERE id = $id";
$result = $conn->query($sql);
$row = $result->fetch_assoc();

$imagePath = "Images/" . $row['image'];
?>

<!DOCTYPE html>
<html>
<head>
    <title><?php echo $row['title']; ?></title>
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

<div class="movie-container">

<img src="<?php echo $imagePath; ?>" class="movie-poster">

<div class="movie-info">
    <h1><?php echo $row['title']; ?> (<?php echo $row['year']; ?>)</h1>

    <p class="stars"><?php echo getStars($row['rating']); ?>

    <p><strong>Director:</strong> <?php echo $row['Director']; ?></p>
    <p><strong>Runtime:</strong> <?php echo $row['runtime']; ?></p>
    <p><strong>Genre:</strong> <?php echo $row['genre']; ?></p>

    <h3>Overview</h3>
    <p><?php echo $row['description']; ?></p>

</div>

</div>


</body>
</html>