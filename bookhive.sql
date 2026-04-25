-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 03, 2025 at 02:01 PM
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
-- Database: `bookhive`
--

-- --------------------------------------------------------

--
-- Table structure for table `book`
--

CREATE TABLE `book` (
  `BookID` int(11) NOT NULL,
  `Title` varchar(250) NOT NULL,
  `Author` varchar(50) NOT NULL,
  `Language` varchar(50) NOT NULL,
  `Genre` varchar(50) NOT NULL,
  `Rating` int(11) DEFAULT NULL,
  `Description` varchar(2000) DEFAULT NULL,
  `Condition` varchar(50) NOT NULL,
  `SharerID` int(11) NOT NULL,
  `EXID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book`
--

INSERT INTO `book` (`BookID`, `Title`, `Author`, `Language`, `Genre`, `Rating`, `Description`, `Condition`, `SharerID`, `EXID`) VALUES
(1, 'A Kite Runner', 'Khaled Hosseni', 'English', 'Historical fiction, Drama, Classic', NULL, 'The Kite Runner is the debut novel of Afghan-American author Khaled Hosseini.[1] Published in 2003 by Riverhead Books, it tells the story of Amir, a young Afghan boy from Wazir Akbar Khan, Kabul. The story is set against a backdrop of tumultuous events, beginning with the collapse of Afghanistan\'s monarchy and the Afghan conflict that sparked shortly thereafter, with a particular focus on the Soviet–Afghan War and the mass exodus of Afghan refugees, as well as the rise of the Taliban regime.', 'New', 3, 2),
(2, 'A Song of Ice and Fire', 'George R. R. Martin', 'English', ' Fiction, Drama, Fantasy', NULL, 'A Song of Ice and Fire takes place in a fictional world in which seasons often last for years and can end unpredictably. Before the events of the first novel, the Seven Kingdoms of Westeros were united under the Targaryen dynasty, establishing military supremacy through their control of dragons. The Targaryens ruled for nearly three hundred years, continuing beyond the extinction of the dragons. Their dynasty eventually ended with a rebellion led by Lord Robert Baratheon, in which Aerys II \"the Mad King\" Targaryen was killed and Robert proclaimed king of the Seven Kingdoms. At the beginning of A Game of Thrones, 15 years have passed since Robert\'s rebellion, with a nine-year-long summer nearing its end.\r\n\r\nThe principal story chronicles the power struggle for the Iron Throne among the great Houses of Westeros following the death of King Robert in A Game of Thrones. Robert\'s heir apparent, the 13-year-old Joffrey, is immediately proclaimed king through the machinations of his mother, Queen Cersei Lannister. When Lord Eddard \"Ned\" Stark—Robert\'s closest friend and chief advisor—discovers that Joffrey and his siblings are the product of incest between Cersei and her twin brother Ser Jaime Lannister, Eddard attempts to unseat Joffrey, but is betrayed and executed for treason. In response, Robert\'s younger brothers Stannis and Renly lay separate claims to the throne. During this period of instability, two of the Seven Kingdoms of Westeros attempt to become independent from the Iron Throne: Eddard\'s eldest son Robb is proclaimed King in the North, while Lord Balon Greyjoy desires to recover the sovereignty of his region, the Iron Islands. The so-called \"War of the Five Kings\" is in full progress by the middle of the second book, A Clash of Kings.', 'Old', 3, 4),
(3, 'Harry Potter and the Philosopher\'s Stone', ' J. K. Rowling', 'English', ' Fiction, Drama, Fantasy', NULL, 'Harry Potter and the Philosopher\'s Stone is a fantasy novel written by British author J. K. Rowling. It is the first novel in the Harry Potter series and was Rowling\'s debut novel. It follows Harry Potter, a young wizard who discovers his magical heritage on his eleventh birthday when he receives a letter of acceptance to Hogwarts School of Witchcraft and Wizardry. Harry makes close friends and a few enemies during his first year at the school. With the help of his friends, Ron Weasley and Hermione Granger, he faces an attempted comeback by the dark wizard Lord Voldemort, who killed Harry\'s parents but failed to kill Harry when he was just 15 months old.', 'Old', 5, 4),
(4, 'Ikigai: The Japanese Secret to a Long and Happy Life', 'Héctor García', 'English', 'Classic', NULL, 'INTERNATIONAL BESTSELLER • 2 MILLION+ COPIES SOLD WORLDWIDE\r\n\r\n“Workers looking for more fulfilling positions should start by identifying their ikigai.” ―Business Insider\r\n \r\n“One of the unintended—yet positive—consequences of the [pandemic] is that it is forcing people to reevaluate their jobs, careers, and lives. Use this time wisely, find your personal ikigai, and live your best life.” ―Forbes\r\n\r\nFind your ikigai (pronounced ee-key-guy) to live longer and bring more meaning and joy to all your days.\r\n\r\n“Only staying active will make you want to live a hundred years.” —Japanese proverb\r\n \r\nAccording to the Japanese, everyone has an ikigai—a reason for living. And according to the residents of the Japanese village with the world’s longest-living people, finding it is the key to a happier and longer life. Having a strong sense of ikigai—where what you love, what you’re good at, what you can get paid for, and what the world needs all overlap—means that each day is infused with meaning. It’s the reason we get up in the morning. It’s also the reason many Japanese never really retire (in fact there’s no word in Japanese that means retire in the sense it does in English): They remain active and work at what they enjoy, because they’ve found a real purpose in life—the happiness of always being busy.\r\n\r\nIn researching this book, the authors interviewed the residents of the Japanese village with the highest percentage of 100-year-olds—one of the world’s Blue Zones. Ikigai reveals the secrets to their longevity and happiness: how they eat, how they move, how they work, how they foster collaboration and community, and—their best-kept secret—how they find the ikigai that brings satisfaction to their lives. And it provides practical tools to help you discover your own ikigai. Because who doesn’t want to find happiness in every day?\r\n\r\nWhat’s your ikigai?', 'New', 3, 3),
(5, 'Pirates of the Caribbean: The Price of Freedom', 'Ann C. Crispin', 'English', 'Adventure novel', NULL, 'Twenty-five-year-old Jack Sparrow is a clean-cut merchant seaman pursuing a legitimate career as a first mate for the East India Trading Company. He sometimes thinks back to his boyhood pirating days, but he doesn\'t miss Teague\'s scrutiny or the constant threat of the noose. Besides, he doesn\'t have much choice—he broke the Code when he freed a friend who had been accused of rogue piracy, and he can no longer show his face in Shipwreck Cove. When Jack\'s ship is attacked by pirates and his captain dies in the altercation, he suddenly finds himself in command.', 'Old', 3, 6),
(7, 'হিমু সমগ্র (Himu Shomogro)', 'Humayun Ahmed', 'Bangla', 'Fiction, Drama', NULL, '“হিমু সমগ্র” বইয়ের ভূমিকা\r\nহিমুকে নিয়ে কতগুলি বই লিখেছি নিজেও জানি না। মন মেজাজ খারাপ থাকলেই হিমু লিখতে বসি। মন ঠিক হয়ে যায়। বেশি লেখার ফল সব সময় শূভ হয় না। আমার ক্ষেত্রেও হয় নি। অনেক জায়গাতেই ল্যাজে গোবরে করে ফেলেছি। হিমুর পাঞ্জাবির পকেট থাকে না অথচ একটা বই-এ লিখেছি সে পকেট থেকে টাকা বের করল। হিমুর মাজেদা খালা এক বই-এ হয়ে গেলো মাজেদা ফুপু। তবে হিমু যে ঠিক আছে তাতেই আমি খুশি। হিমু ঠিক আছে, হিমুর জড়ৎ ঠিক আছে। তার বয়স বাড়ছে না। সে বদলাচ্ছে না। এই আনন্দ সংবাদ নিয়ে ভূমিকা শেষ করেছি।\r\nসব হিমুকে বন্দি করে যে প্রকাশক বিশাল হিমু সমগ্র বের করলেন তাঁকে (মনিরুল হক, অনন্যা। ধন্যবাদ।\r\nহুমায়ূন আহমেদ\r\n13.11.2006\r\n\r\n“হিমু সমগ্র” বইয়ের সূচিপত্র\r\n* ময়ূরাক্ষী\r\n* দরজার ওপাশে\r\n* হিমু\r\n* পারাপার\r\n* এবং হিমু ...\r\n* হিমুর হাতে কয়েকটি নীলপদ্ম\r\n* হিমুর দ্বিতীয় প্রহর\r\n* হিমুর রূপালি রাত্রি\r\n* একজন হিমু কয়েকটি ঝিঝিপোকা\r\n* তোমাদের এই নগরে\r\n* চলে যায় বসন্তের দিন\r\n* সে আসে ধীরে\r\n* আঙুল কাটা জগলু\r\n* হলুদ হিমু কালো র‍্যাব', 'New', 2, 2),
(8, 'নর্স মিথলজি (Norse Mythology)', 'নিল গেইম্যান , মো. ফুয়াদ আল ফিদাহ (অনুবাদক) , ওয়া', 'Bangla', 'Legends, Mythology', NULL, '\"নর্স মিথলজি\" বইয়ের ভূমিকা থেকে নেয়াঃ  গল্পে নর্স দেবতাদেরকে সম্রাট অথবা বীরযােদ্ধা হিসেবে বর্ণনা করা হয়েছে, যাতে করে খ্রিস্টান বিশ্বে খুব সহজেই সেগুলাে ছড়িয়ে দেয়া যায়। এমন কিছু গল্প আর কবিতা আছে, যা আমাদের অজানা অন্যান্য গল্পের ওপর আলােকপাত করে। কত কিছুই না হারিয়ে ফেলেছি আমরা!  নর্স দেবীদের সংখ্যাও কিন্তু নেহাত কম নয়। তাদের অনেকের স্বকীয় বৈশিষ্ট্য অথবা ক্ষমতার কথা আমাদের জানা আছে, কিন্তু অসংখ্য কাহিনী, পুরাণ, আচার অনুষ্ঠানের বিবরণ আমাদের কাছে এসে পৌঁছায়নি। দেবী ইর ছিলেন দেবতাদের চিকিৎসক, যদি আমি তার গল্প শােনাতে পারতাম! যদি শােনাতে পারতাম বিবাহের দেবী ললাফেনের গল্প অথবা প্রেমের দেবী সিয়ােফেনের কাহিনি! জ্ঞানের দেবী ভােরের কথা না হয় বাদই দিলাম! অনেক কিছুই হয়তাে কল্পনা করতে পারি, কিন্তু সেগুলাে মুখে বলার ক্ষমতা আমার নেই। সেই গল্পগুলাে হারিয়ে গিয়েছে, চাপা পড়েছে কালের অতল গহ্বরে, অথবা হয়েছে বিস্মৃত।  যতটা পুঙ্খানুপুঙ্খভাবে সম্ভব আমি গল্পগুলাে বলার চেষ্টা করেছি। মূল প্রবাহ অব্যাহত রেখে যতটুকু আকর্ষণীয়ভাবে ব্যাখ্যা করা যায়, বজায় রেখেছি সে প্রয়াস। কিছু কিছু ক্ষেত্রে বর্ণনার সাথে গল্পের প্রেক্ষাপট বিপরীতমুখী রূপ ধারণ করেছে। তবে আশা করছি, খুব স্পষ্টভাবে নির্দিষ্ট এক কালের নির্দিষ্ট এক জগতকে চিত্রায়িত করবে সে কাহিনিগুলাে। এই গল্পগুলাে নতুন করে লেখার সময় আমি হারিয়ে গিয়েছি সেই পুরনাে দিনগুলােতে, যখন নর্স পুরাণের গল্প পড়ে আমি কল্পনার জগতে হারিয়ে যেতাম। সেই ভূমির কথা ভাবতাম যেখানে প্রথমবারের মতাে এই গল্পগুলাে বর্ণিত হয়েছিল।  সুমেরু প্রভার উজ্জ্বল দীপ্তিময় আকাশের নীচে বসে অথবা অবিরাম গ্রীষ্মের কোন তপ্ত দুপুরে হয়তাে কোন এক গল্পকার শুনিয়ে যেতেন একের পর এক অমূল্য কাহিনী। উৎসুক শ্রোতাবৃন্দ আগ্রহ সহকারে জানতে চাইতেন। থর আর কী করেছিল, রঙধনু আসলে কী জিনিস, কীভাবে জীবন ধারণ করতে হয়, ছন্দ হীন কাব্যের উৎপত্তি কোত্থেকে? আমি বিস্মিত হয়েছি।  লেখা শেষ করে যখন ধারাবাহিকভাবে পড়তে শুরু করেছি, তখন আবিষ্কার করলাম, পুরােটা যেন এক রহস্যময় যাত্রার মতাে লাগছে। এমন এক যাত্রা যেখানে বিশ্ব ব্রহ্মাণ্ডের জন্ম ঘটেছিল আগুন থেকে, এমন এক যাত্রা যার অবসান ঘটেছে বরফের মাঝে। যাত্রা পথে দেখা হয়েছে লােকি, থর অথবা ওডিনের মতাে পরিচিত পরিজনদের সাথে। আবার দেখা হয়েছে এমন অনেকের সাথে যার', 'Good', 2, 3),
(9, 'A Song of Ice and Fire', 'George R. R. Martin', 'English', 'Fiction, Fantasy, Mystery', NULL, 'A Song of Ice and Fire takes place in a fictional world in which seasons often last for years and can end unpredictably. Before the events of the first novel, the Seven Kingdoms of Westeros were united under the Targaryen dynasty, establishing military supremacy through their control of dragons. The Targaryens ruled for nearly three hundred years, continuing beyond the extinction of the dragons. Their dynasty eventually ended with a rebellion led by Lord Robert Baratheon, in which Aerys II \"the Mad King\" Targaryen was killed and Robert proclaimed king of the Seven Kingdoms. At the beginning of A Game of Thrones, 15 years have passed since Robert\'s rebellion, with a nine-year-long summer nearing its end.  The principal story chronicles the power struggle for the Iron Throne among the great Houses of Westeros following the death of King Robert in A Game of Thrones. Robert\'s heir apparent, the 13-year-old Joffrey, is immediately proclaimed king through the machinations of his mother, Queen Cersei Lannister. When Lord Eddard \"Ned\" Stark—Robert\'s closest friend and chief advisor—discovers that Joffrey and his siblings are the product of incest between Cersei and her twin brother Ser Jaime Lannister, Eddard attempts to unseat Joffrey, but is betrayed and executed for treason. In response, Robert\'s younger brothers Stannis and Renly lay separate claims to the throne. During this period of instability, two of the Seven Kingdoms of Westeros attempt to become independent from the Iron Throne: Eddard\'s eldest son Robb is proclaimed King in the North, while Lord Balon Greyjoy desires to recover the sovereignty of his region, the Iron Islands. The so-called \"War of the Five Kings\" is in full progress by the middle of the second book, A Clash of Kings.', 'Old', 2, 6),
(10, 'vbn', 'vbnm', 'dfghjm', 'dfghj,', NULL, 'xcvbnm', 'New', 3, 7),
(11, 'nmfghj', 'ertyui', 'wertyui', 'wretyu', NULL, 'we5r6tyu', 'New', 2, 7),
(12, 'ghj', 'vbn', 'fghj', 'sdf', NULL, 'sd', 'New', 5, 8),
(13, 'erg', 'sdfghj', 'etrhj', 'ertyu', NULL, 'rtyj', 'Good', 6, 8),
(14, 'dfghj', 'dfghjk', 'sdf', 'sdf', NULL, 'sd', 'Good', 2, 9),
(15, 'wert', 'rtg', 'gh', 'rfg', NULL, 'dfg', 'New', 2, NULL),
(16, 'erty', '34', 'er', 'ert', NULL, 're', 'New', 3, 9),
(17, 'asdf', 'sd', 'sd', 'sd', NULL, 'asdcf', 'Good', 3, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `book_rating`
--

CREATE TABLE `book_rating` (
  `RatingID` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `BookID` int(11) NOT NULL,
  `Review` varchar(2000) DEFAULT NULL,
  `Rating` int(11) DEFAULT NULL,
  `ExID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_rating`
--

INSERT INTO `book_rating` (`RatingID`, `UserID`, `BookID`, `Review`, `Rating`, `ExID`) VALUES
(3, 3, 7, '0', 5, 2),
(4, 3, 8, '0', 5, 3),
(5, 3, 9, '0', 5, 6),
(6, 3, 11, '0', 3, 7),
(7, 2, 1, '0', 5, 2),
(8, 2, 4, '0', 5, 3),
(9, 2, 5, '0', 5, 6),
(10, 2, 10, '0', 4, 7),
(11, 6, 12, '0', 5, 8),
(12, 5, 13, '0', 5, 8),
(13, 2, 16, '0', 5, 9),
(14, 3, 14, '0', 5, 9),
(15, 2, 17, '', 4, 10);

-- --------------------------------------------------------

--
-- Table structure for table `credits`
--

CREATE TABLE `credits` (
  `CreditID` int(11) NOT NULL,
  `ExID` int(11) NOT NULL,
  `Date` date NOT NULL,
  `ByCredit` tinyint(1) NOT NULL,
  `ByBookSharing` tinyint(1) NOT NULL,
  `BookID` int(11) NOT NULL,
  `UserID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `exchange`
--

CREATE TABLE `exchange` (
  `ExID` int(11) NOT NULL,
  `User1ID` int(11) NOT NULL,
  `User2ID` int(11) NOT NULL,
  `Book1ID` int(11) NOT NULL,
  `Book2ID` int(11) NOT NULL,
  `Start_Date` date NOT NULL,
  `End_Date` date NOT NULL,
  `Pending` tinyint(1) DEFAULT NULL,
  `Completed` tinyint(1) DEFAULT NULL,
  `Canceled` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exchange`
--

INSERT INTO `exchange` (`ExID`, `User1ID`, `User2ID`, `Book1ID`, `Book2ID`, `Start_Date`, `End_Date`, `Pending`, `Completed`, `Canceled`) VALUES
(2, 3, 2, 1, 7, '2025-09-03', '2025-09-03', 0, 1, 0),
(3, 3, 2, 4, 8, '2025-09-03', '2025-09-03', 0, 1, 0),
(4, 5, 3, 3, 2, '2025-09-04', '2025-09-05', 0, 0, 1),
(5, 3, 2, 5, 9, '2025-09-03', '2025-09-04', 0, 0, 1),
(6, 3, 2, 5, 9, '2025-09-03', '2025-09-03', 0, 1, 0),
(7, 3, 2, 10, 11, '2025-09-01', '2025-09-03', 0, 1, 0),
(8, 5, 6, 12, 13, '2025-09-01', '2025-09-03', 0, 1, 0),
(9, 2, 3, 14, 16, '2025-09-03', '2025-09-03', 0, 1, 0),
(10, 2, 3, 15, 17, '2025-09-01', '2025-09-03', 0, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `own`
--

CREATE TABLE `own` (
  `UserID` int(11) NOT NULL,
  `BookID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `share`
--

CREATE TABLE `share` (
  `Lender` int(11) NOT NULL,
  `Borrower` int(11) NOT NULL,
  `ExID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `UserID` int(200) NOT NULL,
  `Name` varchar(250) NOT NULL,
  `Password` varchar(25) NOT NULL,
  `Email` varchar(50) NOT NULL,
  `Adress` varchar(250) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Rating` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`UserID`, `Name`, `Password`, `Email`, `Adress`, `Phone`, `Rating`) VALUES
(2, 'Sayham', '123456', 'sayham@gmail.com', 'South Banasree, Rampura, Dhaka.', '01234567890', NULL),
(3, 'Habiba', '123456', 'habiba@gmail.com', 'Rayerbazar, Mohammadpur, Dhaka.', '01234567891', NULL),
(4, 'Pial', '1234', 'pial@gmail.com', 'Shanarpar, Narayanganj, Dhaka.', '01234567892', NULL),
(5, 'Usrat', '12345', 'usrat@gmail.com', 'South Banasree, Rampura, Dhaka.', '01234567893', NULL),
(6, 'Zarfiya', '1234567', 'zarfiya@gmail.com', 'Gudaraghat, Gulshan, Dhaka', '01234567894', NULL),
(7, 'Sami', '1234', 'sami@gmail.com', 'Laxmibazar, Old Dhaka', '01112223334', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_rates_book`
--

CREATE TABLE `user_rates_book` (
  `UserID` int(11) NOT NULL,
  `RatingID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_rates_book`
--

INSERT INTO `user_rates_book` (`UserID`, `RatingID`) VALUES
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 13),
(2, 15),
(3, 3),
(3, 4),
(3, 5),
(3, 6),
(3, 14),
(5, 12),
(6, 11);

-- --------------------------------------------------------

--
-- Table structure for table `user_rates_user`
--

CREATE TABLE `user_rates_user` (
  `UserID` int(11) NOT NULL,
  `RatingID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_rates_user`
--

INSERT INTO `user_rates_user` (`UserID`, `RatingID`) VALUES
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 13),
(2, 15),
(3, 3),
(3, 4),
(3, 5),
(3, 6),
(3, 14),
(5, 12),
(6, 11);

-- --------------------------------------------------------

--
-- Table structure for table `user_rating`
--

CREATE TABLE `user_rating` (
  `RatingID` int(11) NOT NULL,
  `User1ID` int(11) NOT NULL,
  `User2ID` int(11) NOT NULL,
  `Review` varchar(2000) DEFAULT NULL,
  `Rating` int(11) DEFAULT NULL,
  `ExID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_rating`
--

INSERT INTO `user_rating` (`RatingID`, `User1ID`, `User2ID`, `Review`, `Rating`, `ExID`) VALUES
(3, 3, 2, '', 5, 2),
(4, 3, 2, '', 5, 3),
(5, 3, 2, '', 5, 6),
(6, 3, 2, '', 3, 7),
(7, 2, 3, '', 5, 2),
(8, 2, 3, '', 5, 3),
(9, 2, 3, '', 5, 6),
(10, 2, 3, '', 4, 7),
(11, 6, 5, '', 5, 8),
(12, 5, 6, '', 5, 8),
(13, 2, 3, '', 5, 9),
(14, 3, 2, '', 5, 9),
(15, 2, 3, '', 5, 10);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`BookID`),
  ADD KEY `SharerID` (`SharerID`),
  ADD KEY `EXID` (`EXID`);

--
-- Indexes for table `book_rating`
--
ALTER TABLE `book_rating`
  ADD PRIMARY KEY (`RatingID`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `BookID` (`BookID`),
  ADD KEY `ExID` (`ExID`);

--
-- Indexes for table `credits`
--
ALTER TABLE `credits`
  ADD PRIMARY KEY (`CreditID`),
  ADD KEY `ExID` (`ExID`),
  ADD KEY `BookID` (`BookID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `exchange`
--
ALTER TABLE `exchange`
  ADD PRIMARY KEY (`ExID`),
  ADD KEY `User1ID` (`User1ID`),
  ADD KEY `User2ID` (`User2ID`),
  ADD KEY `Book1ID` (`Book1ID`),
  ADD KEY `Book2ID` (`Book2ID`);

--
-- Indexes for table `own`
--
ALTER TABLE `own`
  ADD PRIMARY KEY (`UserID`,`BookID`),
  ADD KEY `BookID` (`BookID`);

--
-- Indexes for table `share`
--
ALTER TABLE `share`
  ADD PRIMARY KEY (`Lender`,`Borrower`,`ExID`),
  ADD KEY `Borrower` (`Borrower`),
  ADD KEY `ExID` (`ExID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`UserID`);

--
-- Indexes for table `user_rates_book`
--
ALTER TABLE `user_rates_book`
  ADD PRIMARY KEY (`UserID`,`RatingID`),
  ADD KEY `user_rates_book_ibfk_2` (`RatingID`);

--
-- Indexes for table `user_rates_user`
--
ALTER TABLE `user_rates_user`
  ADD PRIMARY KEY (`UserID`,`RatingID`),
  ADD KEY `RatingID` (`RatingID`);

--
-- Indexes for table `user_rating`
--
ALTER TABLE `user_rating`
  ADD PRIMARY KEY (`RatingID`),
  ADD KEY `User1ID` (`User1ID`),
  ADD KEY `User2ID` (`User2ID`),
  ADD KEY `ExID` (`ExID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `book`
--
ALTER TABLE `book`
  MODIFY `BookID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `book_rating`
--
ALTER TABLE `book_rating`
  MODIFY `RatingID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `credits`
--
ALTER TABLE `credits`
  MODIFY `CreditID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `exchange`
--
ALTER TABLE `exchange`
  MODIFY `ExID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `UserID` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_rating`
--
ALTER TABLE `user_rating`
  MODIFY `RatingID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `book`
--
ALTER TABLE `book`
  ADD CONSTRAINT `book_ibfk_1` FOREIGN KEY (`SharerID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `book_ibfk_2` FOREIGN KEY (`EXID`) REFERENCES `exchange` (`ExID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `book_rating`
--
ALTER TABLE `book_rating`
  ADD CONSTRAINT `book_rating_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `book_rating_ibfk_2` FOREIGN KEY (`BookID`) REFERENCES `book` (`BookID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `book_rating_ibfk_3` FOREIGN KEY (`ExID`) REFERENCES `exchange` (`ExID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `credits`
--
ALTER TABLE `credits`
  ADD CONSTRAINT `credits_ibfk_1` FOREIGN KEY (`ExID`) REFERENCES `exchange` (`ExID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `credits_ibfk_2` FOREIGN KEY (`BookID`) REFERENCES `book` (`BookID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `credits_ibfk_3` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `exchange`
--
ALTER TABLE `exchange`
  ADD CONSTRAINT `exchange_ibfk_1` FOREIGN KEY (`User1ID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `exchange_ibfk_2` FOREIGN KEY (`User2ID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `exchange_ibfk_3` FOREIGN KEY (`Book1ID`) REFERENCES `book` (`BookID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `exchange_ibfk_4` FOREIGN KEY (`Book2ID`) REFERENCES `book` (`BookID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `own`
--
ALTER TABLE `own`
  ADD CONSTRAINT `own_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `own_ibfk_2` FOREIGN KEY (`BookID`) REFERENCES `book` (`BookID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `share`
--
ALTER TABLE `share`
  ADD CONSTRAINT `share_ibfk_1` FOREIGN KEY (`Lender`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `share_ibfk_2` FOREIGN KEY (`Borrower`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `share_ibfk_3` FOREIGN KEY (`ExID`) REFERENCES `exchange` (`ExID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_rates_book`
--
ALTER TABLE `user_rates_book`
  ADD CONSTRAINT `user_rates_book_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_rates_book_ibfk_2` FOREIGN KEY (`RatingID`) REFERENCES `book_rating` (`RatingID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_rates_user`
--
ALTER TABLE `user_rates_user`
  ADD CONSTRAINT `user_rates_user_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_rates_user_ibfk_2` FOREIGN KEY (`RatingID`) REFERENCES `user_rating` (`RatingID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_rating`
--
ALTER TABLE `user_rating`
  ADD CONSTRAINT `user_rating_ibfk_1` FOREIGN KEY (`User1ID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_rating_ibfk_2` FOREIGN KEY (`User2ID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_rating_ibfk_3` FOREIGN KEY (`ExID`) REFERENCES `exchange` (`ExID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
