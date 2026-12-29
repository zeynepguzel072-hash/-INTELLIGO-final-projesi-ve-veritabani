-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1:3306
-- Üretim Zamanı: 29 Ara 2026, 18:18:10
-- Sunucu sürümü: 8.4.7
-- PHP Sürümü: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `game-db`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `games`
--

DROP TABLE IF EXISTS `games`;
CREATE TABLE IF NOT EXISTS `games` (
  `id` int NOT NULL AUTO_INCREMENT,
  `oyun_adi` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tur` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Genel',
  `fiyat` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_unicode_ci,
  `link` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `favori` tinyint(1) NOT NULL DEFAULT '0',
  `satin_alindi` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `games`
--

INSERT INTO `games` (`id`, `oyun_adi`, `tur`, `fiyat`, `aciklama`, `link`, `favori`, `satin_alindi`) VALUES
(23, 'Call of Duty', 'Aksiyon', '69.99 USD', 'Yüksek tempolu askeri FPS aksiyonu.', 'https://store.steampowered.com/app/2519060/Call_of_Duty/', 0, 0),
(24, 'The Last of Us', 'Macera', '59.99 USD', 'Kıyamet sonrası hikaye odaklı aksiyon-macera.', 'https://store.steampowered.com/app/1888930/The_Last_of_Us_Part_I/', 0, 0),
(25, 'The Witcher 1', 'RYO', '9.99 USD', 'Karanlık fantezi atmosferinde klasik RYO.', 'https://store.steampowered.com/app/20900/The_Witcher_Enhanced_Edition_Directors_Cut/', 0, 0),
(26, 'Hades', 'Bağımsız', '12.49 USD', 'Mitolojik temalı hızlı rogue-like aksiyon.', 'https://store.steampowered.com/app/1145360/Hades/', 0, 0),
(27, 'It Takes Two', 'Macera', '39.99 USD', 'İki kişilik işbirliği odaklı macera oyunu.', 'https://store.steampowered.com/app/1426210/It_Takes_Two/', 0, 0),
(28, 'Formula 1 2027', 'Strateji', 'TBA', 'Motor sporları yarış ve takım yönetimi.', 'https://store.steampowered.com/', 0, 0),
(29, 'The Forest', 'Korku', '19.99 USD', 'Açık dünya hayatta kalma ve korku.', 'https://store.steampowered.com/app/242760/The_Forest/', 0, 0),
(30, 'Forza Horizon 6', 'Aksiyon', 'TBA', 'Açık dünya yarış ve otomobil koleksiyonu.', 'https://store.steampowered.com/', 0, 0),
(31, 'God of War', 'Aksiyon', '49.99 USD', 'İskandinav mitolojisinde sinematik aksiyon.', 'https://store.steampowered.com/app/1593500/God_of_War/', 0, 0),
(32, 'Rust', 'Korku', '39.99 USD', 'Çok oyunculu zorlu hayatta kalma deneyimi.', 'https://store.steampowered.com/app/252490/Rust/', 0, 0),
(33, 'PEAK', 'Bağımsız', 'TBA', 'Tırmanış ve keşif odaklı bağımsız oyun.', 'https://store.steampowered.com/', 0, 0),
(34, 'Resident Evil', 'Korku', '19.99 USD', 'Klasik hayatta kalma korku deneyimi.', 'https://store.steampowered.com/app/304240/Resident_Evil/', 0, 0),
(35, 'Red Dead Redemption 2', 'Macera', '59.99 USD', 'Vahşi Batı temalı açık dünya hikaye ve aksiyon-macera.', 'https://store.steampowered.com/app/1174180/Red_Dead_Redemption_2/', 0, 0),
(36, 'Cyberpunk 2077', 'RYO', '44.99 USD', 'Night City\'de geçen fütüristik açık dünya aksiyon-RYO.', 'https://store.steampowered.com/app/1091500/Cyberpunk_2077/', 0, 0),
(37, 'The Witcher 3: Wild Hunt', 'RYO', '29.99 USD', 'Canavar avcısı Geralt\'ın destansı açık dünya macerası.', 'https://store.steampowered.com/app/292030/The_Witcher_3_Wild_Hunt/', 0, 0),
(38, 'Elden Ring', 'RYO', '39.99 USD', 'Zorlu boss savaşları ve devasa fantezi dünyasıyla aksiyon-RYO.', 'https://store.steampowered.com/app/1245620/ELDEN_RING/', 0, 0),
(39, 'Hollow Knight', 'Bağımsız', '5.99 USD', 'El çizimi atmosferik yeraltı dünyasında aksiyon-macera.', 'https://store.steampowered.com/app/367520/Hollow_Knight/', 0, 0),
(40, 'Outlast', 'Korku', '10.49 USD', 'Kamera ışığıyla hayatta kalmaya çalıştığın psikolojik korku.', 'https://store.steampowered.com/app/238320/Outlast/', 0, 0),
(41, 'Sons of the Forest', 'Korku', '14.99 USD', 'Issız bir adada yamyamlar ve mutantlara karşı hayatta kalma.', 'https://store.steampowered.com/app/1326470/Sons_Of_The_Forest/', 0, 0),
(42, 'Grand Theft Auto V', 'Aksiyon', '19.99 USD', 'Los Santos\'ta açık dünya aksiyon, soygun ve çok oyunculu mod.', 'https://store.steampowered.com/app/271590/Grand_Theft_Auto_V/', 0, 0),
(43, 'Stardew Valley', 'Bağımsız', '5.99 USD', 'Çiftlik kurma, keşif ve rahatlatıcı kasaba yaşamı simülasyonu.', 'https://store.steampowered.com/app/413150/Stardew_Valley/', 0, 0),
(44, 'Civilization VI', 'Strateji', '59.99 USD', 'Taş Devri\'nden bilgi çağına imparatorluk kurma stratejisi.', 'https://store.steampowered.com/app/289070/Sid_Meiers_Civilization_VI/', 0, 0);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kullanici_adi` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sifre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  PRIMARY KEY (`id`),
  UNIQUE KEY `kullanici_adi` (`kullanici_adi`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
