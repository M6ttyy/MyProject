-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 24, 2026 at 12:34 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `movies_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `year` int(11) NOT NULL,
  `Director` text NOT NULL,
  `runtime` varchar(100) NOT NULL,
  `genre` varchar(100) NOT NULL,
  `rating` decimal(2,1) NOT NULL,
  `image` varchar(255) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `title`, `year`, `Director`, `runtime`, `genre`, `rating`, `image`, `description`) VALUES
(1, 'Before Sunrise', 1995, 'Richard Linklater', '101 mins', 'Romance, Drama', 8.6, 'before_sunrise.jpg', 'An unexpected meeting on a train leads two travellers to spend an evening wandering through Vienna. As the night unfolds, they share stories and conversations about life and love, exploring new ideas while a quiet intimacy grows between them, knowing it may be their only night together.'),
(2, 'Aftersun', 2022, 'Charlotte Wells', '101 mins', 'Drama', 8.4, 'aftersun.jpg', 'Sophie reflects on the shared joy and private melancholy of a holiday she took with her father twenty years earlier. Memories fill the gaps between camcorder footages as she tries to reconcile the father she knew with the troubled man she didn’t.'),
(3, 'The Thing', 1982, 'John Carpenter', '109 mins', 'Mystery, Science Fiction, Horror', 8.8, 'the_thing.jpg', 'A research team in Antarctica is hunted by a shape-shifting alien that assumes the appearance of its victims'),
(4, 'Heat', 1995, 'Michael Mann', '170 mins', 'Crime, Action, Drama', 8.6, 'heat.jpg', 'Obsessive master thief Neil McCauley leads a top-notch crew on various daring heists throughout Los Angeles while determined detective Vincent Hanna pursues him without rest. Each man recognizes and respects the ability and the dedication of the other even though they are aware their cat-and-mouse game may end in violence.'),
(5, 'Dune: Part 2', 2024, 'Denis Villeneuve', '167 mins', 'Adventure, Science Fiction', 8.8, 'dune2.jpg', 'Follow the mythic journey of Paul Atreides as he unites with Chani and the Fremen while on a path of revenge against the conspirators who destroyed his family. Facing a choice between the love of his life and the fate of the known universe, Paul endeavors to prevent a terrible future only he can foresee.'),
(6, 'Memento', 2000, 'Christopher Nolan', '113 mins', 'Thriller, Mystery', 8.4, 'memento.jpg', 'Leonard Shelby is tracking down the man who murdered his wife. The difficulty of locating his wife’s killer, however, is compounded by the fact that he suffers from a rare, untreatable form of short-term memory loss. Although he can recall details of life before his accident, Leonard cannot remember what happened fifteen minutes ago, where he’s going, or why.'),
(7, 'Phantom Thread', 2017, 'Paul Thomas Anderson', '130 mins', 'Drama, Romance', 8.4, 'phantom_thread.jpg', 'In 1950s London, a renowned dressmaker’s meticulous lifestyle begins drastically changing as his relationship with his young muse intensifies.'),
(8, 'Blue Velvet', 1986, 'David Lynch', '120 mins', 'Crime, Mystery, Thriller', 8.2, 'blue_velvet.jpg', 'The discovery of a severed human ear found in a field leads a young man on an investigation related to a beautiful, mysterious nightclub singer and a group of psychopathic criminals who have kidnapped her child.'),
(9, 'The Batman', 2022, 'Matt Reeves', '177 mins', 'Crime, Mystery, Thriller', 8.0, 'batman.jpg', 'In his second year of fighting crime, Batman uncovers corruption in Gotham City that connects to his own family while facing a serial killer known as the Riddler.'),
(10, 'Goodfellas', 1990, 'Martin Scorsese', '145 mins', 'Crime, Drama', 9.0, 'goodfellas.jpg', 'The true story of Henry Hill, a half-Irish, half-Sicilian Brooklyn kid who is adopted by neighbourhood gangsters at an early age and climbs the ranks of a Mafia family under the guidance of Jimmy Conway.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
