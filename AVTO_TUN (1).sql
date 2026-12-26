-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: MariaDB-11.8:3306
-- Generation Time: Dec 26, 2026 at 03:39 PM
-- Server version: 11.8.6-MariaDB
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `AVTO TUN`
--

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `make` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `year` int(11) NOT NULL,
  `hp` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `location` varchar(150) NOT NULL,
  `seller_name` varchar(100) NOT NULL,
  `seller_since` varchar(100) NOT NULL,
  `seller_phone` varchar(50) NOT NULL,
  `vin` varchar(50) NOT NULL,
  `body` varchar(100) NOT NULL,
  `gen` varchar(100) NOT NULL,
  `engine` varchar(50) NOT NULL,
  `vol` varchar(50) NOT NULL,
  `gearbox` varchar(50) NOT NULL,
  `drive` varchar(50) NOT NULL,
  `trim` varchar(100) NOT NULL,
  `mileage` varchar(50) NOT NULL,
  `car_condition` varchar(50) NOT NULL,
  `gas` varchar(50) NOT NULL,
  `wheel` varchar(50) NOT NULL,
  `customs` varchar(20) NOT NULL,
  `exchange` varchar(20) NOT NULL,
  `ext_color_name` varchar(50) NOT NULL,
  `ext_color_hex` varchar(20) NOT NULL,
  `wheels` varchar(50) NOT NULL,
  `lights` varchar(50) NOT NULL,
  `int_color_name` varchar(50) NOT NULL,
  `int_color_hex` varchar(20) NOT NULL,
  `interior` varchar(100) NOT NULL,
  `sunroof` varchar(100) NOT NULL,
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`features`)),
  `tax` varchar(100) NOT NULL,
  `desc_title` varchar(255) NOT NULL,
  `desc_bullets` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`desc_bullets`)),
  `desc_footer` text NOT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`images`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `name`, `make`, `model`, `year`, `hp`, `price`, `location`, `seller_name`, `seller_since`, `seller_phone`, `vin`, `body`, `gen`, `engine`, `vol`, `gearbox`, `drive`, `trim`, `mileage`, `car_condition`, `gas`, `wheel`, `customs`, `exchange`, `ext_color_name`, `ext_color_hex`, `wheels`, `lights`, `int_color_name`, `int_color_hex`, `interior`, `sunroof`, `features`, `tax`, `desc_title`, `desc_bullets`, `desc_footer`, `images`) VALUES
(1, 'Toyota Camry', 'Toyota', 'Camry', 2022, 203, 24500, 'Երևան › Կենտրոն', 'Արման', '5 տարի ԱվտոՏուն-ում', '+374 91 11-22-33', '4T1G11AK5NU000123', 'Սեդան', 'XV70 (2017 - 2024)', 'Բենզին', '2.5 L', 'Ավտոմատ', 'Առջևի', 'SE', '42,000 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Ոչ', 'Սպիտակ', '#f5f5f5', 'R18', 'LED', 'Սև', '#181a1f', 'Կաշի / Գործվածք', 'Լյուկ', '[\"Օդորակիչ\",\"Կրուիզ-կոնտրոլ\",\"Մգեցված ապակիներ\"]', '≈ 65,000 ֏ / տարի', 'Վաճառվում է թարմ վիճակում գտնվող Toyota Camry SE, 2022 թ.', '[\"Վազքը՝ 42 000 կմ օրիգինալ\",\"Շարժիչը՝ 2.5 լ բենզին\",\"Հետընթացի տեսախցիկ և գծերի վերահսկում\"]', 'Գտնվում է անթերի վիճակում, պատրաստ է ցանկացած ստուգման։', '[\"img/1.jpg\",\"img/2.jpg\",\"img/3.jpg\",\"img/4.jpg\"]'),
(2, 'BMW 330i', 'BMW', '330i', 2023, 255, 41800, 'Երևան › Արաբկիր', 'Դավիթ', '8 տարի ԱվտոՏուն-ում', '+374 93 44-55-66', 'WBA5R1C50KAK88912', 'Սեդան', 'G20 (2019 - 2024)', 'Բենզին', '2.0 L', 'Ավտոմատ', 'Հետևի', 'M Sport', '19,500 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Այո', 'Կապույտ', '#1f4fff', 'R19', 'Laser LED', 'Շագանակագույն', '#6b3e26', 'Կաշի', 'Լյուկ', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Տաքացվող ղեկ\",\"Կրուիզ-կոնտրոլ\"]', '≈ 110,000 ֏ / տարի', 'Վաճառվում է BMW 330i M Sport փաթեթով, 2023 թ.', '[\"Վազքը՝ 19 500 կմ\",\"M Sport կախոց և արգելակներ\",\"Harman Kardon աուդիո համակարգ\"]', 'Անթերի գործարանային վիճակ։', '[\"img/5.jpg\",\"img/6.jpg\",\"img/7.jpg\",\"img/8.jpg\"]'),
(3, 'Mercedes C200', 'Mercedes-Benz', 'C-Class (C200)', 2021, 204, 36200, 'Արմավիր › Էջմիածին', 'Սևակ', '13 տարի ԱվտոՏուն-ում', '+374 99 00-00-01', 'W1K2050801F992341', 'Սեդան', 'W205 (2018 - 2021)', 'Բենզին', '1.5 L Turbo', 'Ավտոմատ', 'Հետևի', 'AMG Line', '54,000 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Այո', 'Սև', '#181a1f', 'R18', 'LED High Performance', 'Սև', '#181a1f', 'Կաշի', 'Լյուկ', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Կրուիզ-կոնտրոլ\",\"Մգեցված ապակիներ\"]', '≈ 78,000 ֏ / տարի', 'Վաճառվում է Mercedes-Benz C200 AMG Line, 2021 թ.', '[\"Վազքը՝ 54 000 կմ\",\"Փոխանցման տուփը՝ 9G-TRONIC ավտոմատ\",\"Ամբողջական AMG արտաքին և ներքին փաթեթ\"]', 'Խնամված մեքենա է, վթարի չի ենթարկվել։ Հնարավոր է փոխանակում։', '[\"img/9.jpg\",\"img/10.jpg\",\"img/11.jpg\",\"img/12.jpg\"]'),
(4, 'Tesla Model 3', 'Tesla', 'Model 3', 2023, 283, 39900, 'Երևան › Դավթաշեն', 'Հայկ', '4 տարի ԱվտոՏուն-ում', '+374 94 77-88-99', '5YJ3E1EA1PF441209', 'Սեդան', 'Highland / Facelift (2021 - 2023)', 'Էլեկտրական', '60 kWh', 'Ավտոմատ', 'Հետևի', 'Standard Range Plus', '14,200 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Ոչ', 'Մոխրագույն', '#6c727f', 'R18 Aero', 'Matrix LED', 'Սպիտակ', '#f5f5f5', 'Էկո-կաշի', 'Պանորամային տանիք', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Տաքացվող ղեկ\",\"Autopilot\"]', '0 ֏ / տարի (էլեկտրական)', 'Վաճառվում է Tesla Model 3, 2023 թ.', '[\"Մեկ լիցքավորմամբ անցնում է մինչև 490 կմ\",\"AMD Ryzen պրոցեսոր և ջերմային պոմպ (Heat Pump)\",\"Անթերի սպիտակ սրահ\"]', 'Ներմուծվել է առանց վթարի, տրվում է օրիգինալ լիցքավորիչը։', '[\"img/13.jpg\",\"img/14.jpg\",\"img/15.jpg\",\"img/16.jpg\"]'),
(5, 'Hyundai Tucson', 'Hyundai', 'Tucson', 2022, 187, 27300, 'Կոտայք › Աբովյան', 'Գևորգ', '6 տարի ԱվտոՏուն-ում', '+374 98 33-22-11', 'KM8JB3AE8NU105432', 'Ամենագնաց / Քրոսովեր', 'NX4 (2021 - 2024)', 'Բենզին', '2.5 L', 'Ավտոմատ', 'Լիաքարշակ', 'SEL Convenience', '38,500 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Այո', 'Արծաթագույն', '#c4c9d1', 'R19', 'LED', 'Սև', '#181a1f', 'Կաշի', 'Պանորամային լյուկ', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Կրուիզ-կոնտրոլ\",\"Մգեցված ապակիներ\"]', '≈ 58,000 ֏ / տարի', 'Վաճառվում է Hyundai Tucson AWD, 2022 թ.', '[\"Լիաքարշակ համակարգ (HTRAC AWD)\",\"Թվային վահանակ և անլար լիցքավորում\",\"Փոխված են բոլոր յուղերն ու ֆիլտրերը\"]', 'Ընտանեկան հարմարավետ և խնայող քրոսովեր։', '[\"img/17.jpg\",\"img/18.jpg\",\"img/19.jpg\",\"img/20.jpg\"]'),
(6, 'Audi A4', 'Audi', 'A4', 2020, 190, 29700, 'Երևան › Մալաթիա-Սեբաստիա', 'Վահե', '9 տարի ԱվտոՏուն-ում', '+374 95 66-77-88', 'WAUANAF42LN007890', 'Սեդան', 'B9 Facelift (2019 - 2023)', 'Բենզին', '2.0 L TFSI', 'Ավտոմատ', 'Լիաքարշակ', 'Premium Plus Quattro', '61,000 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Ոչ', 'Սև', '#181a1f', 'R18', 'Matrix LED', 'Սև', '#181a1f', 'Կաշի', 'Լյուկ', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Տաքացվող ղեկ\",\"Կրուիզ-կոնտրոլ\"]', '≈ 72,000 ֏ / տարի', 'Վաճառվում է Audi A4 Quattro S-Line, 2020 թ.', '[\"Quattro լիաքարշակ համակարգ\",\"Virtual Cockpit թվային էկրան\",\"Bang & Olufsen 3D աուդիո համակարգ\"]', 'Գերազանց տեխնիկական և արտաքին վիճակ։', '[\"img/21.jpg\",\"img/22.jpg\",\"img/23.jpg\",\"img/24.jpg\"]'),
(7, 'Mercedes-Benz GLE-Class', 'Mercedes-Benz', 'GLE-Class', 2016, 367, 45000, 'Արմավիր › Էջմիածին', 'Sevak', '13 տարի ԱվտոՏուն-ում', '+374 99 00-00-01', 'WDC2923641A029273', 'Ամենագնաց / Քրոսովեր', 'W166 (2015 - 2018)', 'Բենզին', '3.0 L', 'Ավտոմատ', 'Լիաքարշակ', 'GLE 450 AMG 4MATIC', '107,000 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Այո', 'Սև', '#181a1f', 'R20', 'LED', 'Սև', '#181a1f', 'Կաշի', 'Առանց լյուկ', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Տաքացվող ղեկ\",\"Օդափոխվող նստատեղեր\",\"Կրուիզ-կոնտրոլ\",\"Մգեցված ապակիներ\"]', '≈ 200,250 ֏ / տարի', 'Վաճառվում է Mercedes-Benz GLE 450 AMG 4MATIC Coupé, 2016 թ.', '[\"Վազքը՝ 100 000 կմ\",\"Շարժիչը՝ 3.0 լ բենզին, բիտուրբո\",\"Փոխանցման տուփը՝ ավտոմատ\",\"Քարշակը՝ լիաքարշ 4MATIC\",\"Գույնը՝ սև, AMG փաթեթ\",\"Սև կաշվե սրահ, էլեկտրական կարգավորմամբ նստատեղեր\"]', 'Մեքենան գնված է Հայաստանում՝ պաշտոնական ներկայացուցչությունից։ Վթարի չի ենթարկվել։ Հնարավոր է փոխանակում այլ մեքենայի հետ։', '[\"img/25.jpg\",\"img/26.jpg\",\"img/27.jpg\",\"img/28.jpg\"]'),
(8, 'Honda Civic', 'Honda', 'Civic', 2021, 180, 21900, 'Շիրակ › Գյումրի', 'Նարեկ', '3 տարի ԱվտոՏուն-ում', '+374 94 55-44-33', '2HGFC1F35MH501188', 'Սեդան', '10th Gen Facelift (2019 - 2021)', 'Բենզին', '1.5 L Turbo', 'Ավտոմատ', 'Առջևի', 'EX', '48,000 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Ոչ', 'Կարմիր', '#c62828', 'R17', 'LED', 'Սև', '#181a1f', 'Կաշի', 'Լյուկ', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Կրուիզ-կոնտրոլ\"]', '≈ 52,000 ֏ / տարի', 'Վաճառվում է Honda Civic 1.5 Turbo, 2021 թ.', '[\"Վազքը՝ 48 000 կմ\",\"Շարժիչը՝ 1.5 լ տուրբո բենզին\",\"Հարմարավետ և խնայող քաղաքային մեքենա\"]', 'Անթերի վիճակում է, բոլոր տեխսպասարկումները կատարված են ժամանակին։', '[\"img/29.jpg\",\"img/30.jpg\",\"img/31.jpg\",\"img/32.jpg\"]'),
(9, 'Nissan Rogue', 'Nissan', 'Rogue', 2022, 201, 25800, 'Երևան › Աջափնյակ', 'Տիգրան', '7 տարի ԱվտոՏուն-ում', '+374 96 12-34-56', '5N1BT3BB8NC610452', 'Ամենագնաց / Քրոսովեր', 'T33 (2021 - 2024)', 'Բենզին', '1.5 L VC-Turbo', 'Ավտոմատ', 'Լիաքարշակ', 'SV AWD', '33,400 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Այո', 'Սպիտակ', '#f5f5f5', 'R18', 'LED', 'Մոխրագույն', '#8e95a2', 'Կաշի / Գործվածք', 'Պանորամային լյուկ', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Տաքացվող ղեկ\",\"Կրուիզ-կոնտրոլ\",\"Մգեցված ապակիներ\"]', '≈ 61,000 ֏ / տարի', 'Վաճառվում է Nissan Rogue SV AWD, 2022 թ.', '[\"Վազքը՝ 33 400 կմ\",\"Շարժիչը՝ 1.5 լ VC-Turbo, 201 ձ.ուժ\",\"ProPILOT Assist և շրջանաձև տեսախցիկներ\"]', 'Հարմարավետ և ընդարձակ քրոսովեր, վթարի չի ենթարկվել։', '[\"img/33.jpg\",\"img/34.jpg\",\"img/35.jpg\",\"img/36.jpg\"]'),
(10, 'Ford Mustang', 'Ford', 'Mustang', 2021, 310, 34500, 'Երևան › Կենտրոն', 'Արթուր', '5 տարի ԱվտոՏուն-ում', '+374 77 89-10-11', '1FA6P8TH6M5108924', 'Կուպե', 'S550 Facelift (2018 - 2023)', 'Բենզին', '2.3 L EcoBoost', 'Ավտոմատ', 'Հետևի', 'EcoBoost Premium', '26,800 կմ', 'Չվթարված', 'Չտեղադրված', 'Ձախ', 'Այո', 'Ոչ', 'Կապույտ', '#1f4fff', 'R19', 'LED', 'Սև', '#181a1f', 'Կաշի', 'Առանց լյուկ', '[\"Օդորակիչ\",\"Տաքացվող նստատեղեր\",\"Օդափոխվող նստատեղեր\",\"Կրուիզ-կոնտրոլ\"]', '≈ 135,000 ֏ / տարի', 'Վաճառվում է Ford Mustang EcoBoost Premium, 2021 թ.', '[\"Վազքը՝ 26 800 կմ\",\"Շարժիչը՝ 2.3 լ EcoBoost, 310 ձ.ուժ\",\"10-աստիճան ավտոմատ փոխանցման տուփ և վարման ռեժիմներ\"]', 'Աչքի ընկնող և դինամիկ կուպե՝ լավ պահպանված վիճակում։', '[\"img/37.jpg\",\"img/38.jpg\",\"img/39.jpg\",\"img/40.jpg\"]');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `user_id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `user_id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_price` int(11) NOT NULL,
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`items`)),
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `created_at`) VALUES
(1, '2w2sw', 'melinekroyan691@gmail.com', '$2y$10$szXjIrnwJT.FeHVtzc2T3OPaFLKBDBPFzkatPRmnU6CQ2N6ks/HyC', '2026-12-22 09:52:11'),
(2, 'poxos', 'poxosyan@mail.ru', '$2y$10$DLWPHbRNEHM0DodEDOeBRe/rVM9UZqNYad.AKzvz9wq3oj2N0/X9i', '2026-12-22 09:54:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`user_id`,`car_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`user_id`,`car_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
