-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 17, 2025 at 03:23 AM
-- Server version: 10.5.27-MariaDB
-- PHP Version: 8.3.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `twwtestc0de_test`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `banned` int(11) NOT NULL DEFAULT 0,
  `rank` varchar(255) NOT NULL DEFAULT 'members',
  `ip` varchar(255) DEFAULT NULL,
  `ngaythamgia` datetime DEFAULT current_timestamp(),
  `email` varchar(255) DEFAULT NULL,
  `sodu` varchar(255) NOT NULL DEFAULT '0',
  `tongtieu` varchar(255) NOT NULL DEFAULT '0',
  `tongnap` varchar(255) NOT NULL DEFAULT '0',
  `hoahong` int(11) NOT NULL DEFAULT 0,
  `avatar` varchar(255) NOT NULL DEFAULT 'avatar.gif',
  `access_key` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `banned`, `rank`, `ip`, `ngaythamgia`, `email`, `sodu`, `tongtieu`, `tongnap`, `hoahong`, `avatar`, `access_key`) VALUES
(1, 'admin', '$2y$07$Ih.RDxQr7akMCAqko6fk4eLEey/J0UUGi.0X5w5Hhqxkm//RJwB0O', 0, 'admin', '113.178.34.110', '2025-06-17 08:17:00', 'ditmemay123@gmail.com', '0', '0', '0', 0, '#cd15d0', '8802341de370-28e1-453c-b1a5-6f981bccdfbc');

-- --------------------------------------------------------

--
-- Table structure for table `ws_dsgoi`
--

CREATE TABLE `ws_dsgoi` (
  `dsgoi_id` int(11) NOT NULL,
  `tengoi` varchar(255) NOT NULL,
  `giagoi` int(11) NOT NULL,
  `gioihanbill` int(11) NOT NULL DEFAULT 0,
  `hansudung` varchar(200) NOT NULL DEFAULT '1',
  `ngaytao` datetime NOT NULL DEFAULT current_timestamp(),
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ws_dsgoi`
--

INSERT INTO `ws_dsgoi` (`dsgoi_id`, `tengoi`, `giagoi`, `gioihanbill`, `hansudung`, `ngaytao`, `trangthai`) VALUES
(1, 'Gói Vip 1', 30000, 30, '1', '2025-01-11 21:44:52', 1),
(2, 'Gói Vip 2', 99000, 100, '7', '2025-01-11 21:45:45', 1),
(3, 'Gói Vip 3', 249000, 200, '30', '2025-01-11 21:47:22', 1),
(4, 'Gói Vip 4', 650000, 300, '90', '2025-01-11 21:48:06', 1),
(5, 'Gói Vip 5', 1600000, 100000, '365', '2025-01-11 21:49:32', 1),
(6, 'Gói Vip 6', 5000000, 100000, '100000', '2025-01-11 21:51:02', 1);

--
-- Triggers `ws_dsgoi`
--
DELIMITER $$
CREATE TRIGGER `update_gioihanbill` AFTER UPDATE ON `ws_dsgoi` FOR EACH ROW BEGIN
    UPDATE ws_plans 
    SET gioihanbill = NEW.gioihanbill 
    WHERE tengoi = CONCAT('vip', NEW.dsgoi_id);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `ws_freebill`
--

CREATE TABLE `ws_freebill` (
  `freebill_id` int(11) NOT NULL,
  `taikhoan` varchar(255) NOT NULL,
  `thoigian` datetime DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_history_bank`
--

CREATE TABLE `ws_history_bank` (
  `bank_id` int(11) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `loai` varchar(255) NOT NULL,
  `magiaodich` varchar(255) NOT NULL,
  `sotien` int(11) NOT NULL DEFAULT 0,
  `noidung` text DEFAULT NULL,
  `thoigian` datetime NOT NULL DEFAULT current_timestamp(),
  `trangthai` enum('thatbai','thanhcong') DEFAULT 'thatbai'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_history_card`
--

CREATE TABLE `ws_history_card` (
  `card_id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `taikhoan` varchar(255) DEFAULT NULL,
  `loaithe` varchar(50) DEFAULT NULL,
  `mathe` varchar(20) DEFAULT NULL,
  `seriel` varchar(20) DEFAULT NULL,
  `menhgia` int(11) DEFAULT NULL,
  `thoigian` datetime DEFAULT current_timestamp(),
  `trangthai` enum('thanhcong','thatbai','choxuly') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_history_fakebill`
--

CREATE TABLE `ws_history_fakebill` (
  `fakebill_id` int(11) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `namebill` varchar(255) NOT NULL,
  `image` text DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `time` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_history_products`
--

CREATE TABLE `ws_history_products` (
  `history_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `taikhoan` varchar(255) NOT NULL,
  `giamua` int(11) NOT NULL,
  `ngaymua` datetime NOT NULL DEFAULT current_timestamp(),
  `magiaodich` varchar(255) NOT NULL,
  `trangthai` varchar(255) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_limitbill`
--

CREATE TABLE `ws_limitbill` (
  `limitbill_id` int(11) NOT NULL,
  `taikhoan` varchar(255) NOT NULL,
  `ngaytao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_logs`
--

CREATE TABLE `ws_logs` (
  `log_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `content` varchar(500) NOT NULL,
  `time` datetime DEFAULT current_timestamp(),
  `action` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ws_logs`
--

INSERT INTO `ws_logs` (`log_id`, `username`, `content`, `time`, `action`) VALUES
(1, 'adconmem', 'đăng ký tài khoản mới', '2025-06-17 08:17:00', 'Đăng Ký Tài Khoản');

-- --------------------------------------------------------

--
-- Table structure for table `ws_newfeeds`
--

CREATE TABLE `ws_newfeeds` (
  `newfeeds_id` int(11) NOT NULL,
  `tieude` varchar(255) NOT NULL,
  `noidung` text NOT NULL,
  `loai` varchar(50) DEFAULT NULL,
  `ngaydang` datetime DEFAULT current_timestamp(),
  `trangthai` tinyint(1) DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ws_newfeeds`
--

INSERT INTO `ws_newfeeds` (`newfeeds_id`, `tieude`, `noidung`, `loai`, `ngaydang`, `trangthai`) VALUES
(1, 'Tin Tức #1', '<img src=\"https://imgur.com/JS3Z97t.gif\" width=\"20\"> Khi quý khách nạp&nbsp;tiền, vui lòng ghi đầy đủ nội dung bank trước khi chuyển, và hãy luôn đọc và&nbsp;để ý các lưu ý mà chúng tôi đã ghi rõ.<img src=\"https://imgur.com/Sd4JMGu.gif\" width=\"20\"> Chúng tôi có bán&nbsp;code fakebill này với giá siêu rẻ cho các khách hàng kinh doanh, mọi chi tiết xin vui lòng liên hệ đến chúng tôi.<br>Tag: fakebill, web fakebill, fake bdsd, web fake cccd, fake cccd, fakebil thanhdieu, fake bill miễn phí', 'primary', '2024-06-20 00:00:00', 1),
(2, 'Thông Báo Khẩn Cấp', ' <img src=\"https://imgur.com/a54JAh8.gif\" width=\"20\">&ensp;Kính Chào Khách Hàng,\n\n🌪 Hệ thống chúng tôi gặp sự cố không mong muốn, có những tài khoản đã nạp mà bị reset số dư về 0đ hoặc tổng nạp bị reset về 0đ hãy chụp ảnh tài khoản trên web + bill chuyển tiền để admin check và hoàn lại tiền trong web về như\n                                            cũ.\n\n<img src=\"https://imgur.com/Rs7xac5.gif\" width=\"20\">&ensp;Đối với các trường hợp nạp mà chưa được cộng tiền vui lòng kiểm tra xem đã ghi nội dung hay chưa, và có đúng hay không, nếu đã đúng nd mà chưa được cộng tiền hãy gửi bill cho admin.\n\n <a href=\"https://t.me/WsThanhDieu\" target=\"_blank\">https://t.me/WsThanhDieu</a>', 'warning', '2024-07-31 00:00:00', 1),
(3, 'Tin Tức #2', '➡️ Cực hot, siêu giảm giá cho tất cả các gói thành viên VIP <img src=\"https://i.imgur.com/qvSmhvo.png\" width=\"20\">.\n🙅 Còn chần chờ gì nữa mà không nâng cấp ngay, tạo bill không có watermark và không giới hạn lần tạo bill.  \n<img src=\"https://imgur.com/XnaqI6Z.png\" width=\"20\"> Hiệu lực áp dụng cho cuối tháng này, hãy nhanh tay thuê ngay kẻo bỏ lỡ !!!.', 'primary', '2024-07-31 00:00:00', 1),
(4, 'Siêu Giảm Giá', '<img src=\"https://i.imgur.com/stN5Rel.gif\" width=\"20\">&ensp;Nhân dịp ngày Quốc tế Bạn gái.\n<img src=\"https://i.imgur.com/fmCupKL.png\" width=\"15\">&ensp;Chúng tôi hạ giá gói VIP1 xuống chỉ còn 7k, gói VIP2 chỉ còn 299k, đặc biệt gói VIP3 chỉ còn 999k.\n👉&ensp;Nhanh tay nhấn vào <a href=\"/thue-goi\">Thuê Gói VIP</a> để mua ngay trong hôm nay, áp dụng giảm giá kể từ ngày 01/08 đến cuối ngày 02/08.', 'primary', '2024-08-01 00:00:00', 1),
(5, 'Tin Tức #3', '<img src=\"https://i.imgur.com/aPDbjca.gif\" width=\"20\">&ensp;Đã hết thời gian khuyến mãi giảm giá các gói VIP!!!\n<img src=\"https://i.imgur.com/7MqSOai.png\" width=\"24\">Website sắp ra fake bill biến động số dư, fake cccd nên sẽ tăng giá lên để phù hợp với tính năng này.\n✅ Nền tảng fake bill không giới hạn số lần tạo, tự tin là những dịch vụ hàng đầu về fake bill chuyển khoản, cung cấp các app fakebill chuyên nghiệp.', 'primary', '2024-08-04 00:00:00', 1),
(6, 'Bản Cập Nhật & Vá Lỗi', '<img src=\"https://i.imgur.com/Daw8j7T.gif\" width=\"20\">&ensp;Fake biến động số dư đã có mặt trên nền tảng fakebill, quý khách vui lòng kiểm tra và sử dụng.\n<img src=\"https://i.imgur.com/TB6V1ww.gif\" width=\"20\"> Trong quá trình sử dụng, quý khách gặp các vấn đề gặp lỗi hoặc cần được sự hỗ trợ, vui lòng liên hệ đến telegram của chúng tôi.\n<img src=\"https://i.imgur.com/aPDbjca.gif\" width=\"20\">&ensp;Hệ thống vẫn đang nâng cấp và thêm tính năng cho các fakebill ngân hàng. Vui lòng kiên nhẫn chờ đợi.', 'primary', '2024-08-06 00:00:00', 1);

-- --------------------------------------------------------

--
-- Table structure for table `ws_otpmailler`
--

CREATE TABLE `ws_otpmailler` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `otp_code` varchar(10) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL,
  `is_used` tinyint(1) DEFAULT 0,
  `token` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_plans`
--

CREATE TABLE `ws_plans` (
  `plans_id` int(11) NOT NULL,
  `taikhoan` varchar(255) DEFAULT NULL,
  `tengoi` varchar(255) DEFAULT NULL,
  `giatien` int(11) NOT NULL DEFAULT 0,
  `gioihanbill` int(11) NOT NULL,
  `ngaymua` datetime DEFAULT NULL,
  `ngayhethan` datetime NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_products`
--

CREATE TABLE `ws_products` (
  `id` int(11) NOT NULL,
  `taikhoan` varchar(255) DEFAULT NULL,
  `tieude` varchar(255) DEFAULT NULL,
  `noidung` longtext DEFAULT NULL,
  `hinhthunho` text DEFAULT NULL,
  `anhsanpham` text DEFAULT NULL,
  `giatien` int(11) DEFAULT 0,
  `ngaydang` datetime DEFAULT current_timestamp(),
  `slug` varchar(255) DEFAULT NULL,
  `download_url` varchar(255) NOT NULL,
  `ngaycapnhat` datetime NOT NULL DEFAULT current_timestamp(),
  `trangthai` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_ref`
--

CREATE TABLE `ws_ref` (
  `ref_id` int(11) NOT NULL,
  `magiaodich` varchar(255) DEFAULT NULL,
  `nguoigioithieu` varchar(255) NOT NULL,
  `nguoiduocgioithieu` varchar(255) NOT NULL,
  `thoigian` datetime DEFAULT current_timestamp(),
  `hoahong` int(11) DEFAULT 0,
  `trangthai` enum('thanhcong','thatbai','choxuly') DEFAULT 'choxuly'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_rsakey`
--

CREATE TABLE `ws_rsakey` (
  `rsa_id` int(11) NOT NULL,
  `public_key` text NOT NULL,
  `private_key` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ws_rsakey`
--

INSERT INTO `ws_rsakey` (`rsa_id`, `public_key`, `private_key`) VALUES
(1, 'MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAv/f2Q78iAkoOfMXxzAdq\naW72xHkhn8Ups48VP32IoqL4Gx0GchwCi4LXOAR1h05S65Z8DkUF+VP3gWKdW48F\nC5pPaE9T8gZjieCQSXmQzjJXC9yF1FpmfncbC5FV8ZeM7wqgtHiQcuHcfx/hqHIp\nHp3CwMWKNKOB675IO162rDMKMRq/Dj2qAHM+7s4+YkyLog35t8NZov4qI2IkoPJe\n1scOZKsIXfiduURaRuT852p1nv3ubeglo8vnTuAHp/rMeZ6bUXO4vaqVDH4btkv/\nefcPxyLuuUxYU/lASbIMnDYEUgcJmssB8yS5oiv+lVhEOBg3yRfFWwPIS3HeLvUJ\nRQIDAQAB', '-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAv/f2Q78iAkoOfMXxzAdqaW72xHkhn8Ups48VP32IoqL4Gx0G\nchwCi4LXOAR1h05S65Z8DkUF+VP3gWKdW48FC5pPaE9T8gZjieCQSXmQzjJXC9yF\n1FpmfncbC5FV8ZeM7wqgtHiQcuHcfx/hqHIpHp3CwMWKNKOB675IO162rDMKMRq/\nDj2qAHM+7s4+YkyLog35t8NZov4qI2IkoPJe1scOZKsIXfiduURaRuT852p1nv3u\nbeglo8vnTuAHp/rMeZ6bUXO4vaqVDH4btkv/efcPxyLuuUxYU/lASbIMnDYEUgcJ\nmssB8yS5oiv+lVhEOBg3yRfFWwPIS3HeLvUJRQIDAQABAoIBAH2ev9JZUuH4oD5a\nMf53o9TWvjiXo78vgDh2G0tu1GjJCF6FweAOIEQ3HKsVj+s4/94WnZug42Xi4oYS\niDKQBpcvJWN29dHdCGoDP6g1GuMz4e5rIlBxz7xWKKaLNphfueP7Kmqusqfa0TWH\nIV3fRrU4O2d2XRhRHwWrgQ0Iz7Uilt8e1t1YkW/UNBIYc6/g7AFCl52Y9PJ1js6D\ntjzDU82LbK7vlJdOfPiIZgttat5etCQmVk66usOdQb4cHqvTSOn9QfCmXaUjibIW\nZekgNRO6FyWcK+/tkMhMLprh5nlXumEH9KtQ86rffg7Qu8pVjBTKznG2WPrAgMTP\nXoXaGQkCgYEA5oqLme17iquh11XYxlFNOCAnOyoNpesoH6wC6USK3YsVxyZdfINC\ncOs4niG+ijZGUy8V7ps+Bc19slG0PXuWZzjEMG9XyxApgdnXK0IONqHr9VmkTc+U\ns2IlFjqq9EkKPFTcC7Fe2noiquku24Zw5xDQqjt54T3Br0d3ClYPeEMCgYEA1Sr1\n1EpYCwJoZKKK3svbbWzTe2voeUgx6brq69jLpJS/48rd4xvFTLLjpD651y4/o1ho\nffXIJB783GuIVVST7kPurYNl7BrUwoHE0lkCNaco33n/mrE9Ghx0spgs99s48HHF\nQK1NQ1m1wI7+9b6oAMtPmqihEAeqD+kUzEt0w9cCgYEAlO/enlP5Iy4cgUQZpo1x\nqJfFIIjbhlw0cLmsq8y3NcccC6uya7VU4CRmUGqWcS39ItJhhePPHuqRkPkNy0aj\ndQ4MWQolmq9XUWdNhcnH6u2Sxc/iwM4hT/5Q3VqLhQQG09Ey028ES3rqGKZKulHR\ncMXBOKjx5V0DWtx9gDT3C4cCgYBIgfhkYXVZKVSBBpjd99GHgwDcdnP47QmtSxsl\nZfS+4qnyvcqDuap+0EqGT5+/Bcg3s5a3YabWQoQYJauV+tLmtMy20H8WtHmyP5nH\nQudxgI5ylXjQEYGLJCq9pO2G0Vao0soZmdkyE42zFfC7fkJ/IqjNHpbKcRDzoICm\njPQGuQKBgQDB3ujkAyHU3djCNnwHjG3hfQRFyiTd8KfbpE6rKPTI0NSf4PY1WtpO\neYi8tXS9Yoe2Gznlv0qMQXKwwI45IhrWOKiecwL+RW9f4LqrTzyH7mRM/zUgm10O\nvEvwPUo8cfNYyG91uvasFPFWcpGi3ePZtffC45k9kW+Nvx/GIcmlPw==\n-----END RSA PRIVATE KEY-----');

-- --------------------------------------------------------

--
-- Table structure for table `ws_scaninfo`
--

CREATE TABLE `ws_scaninfo` (
  `scaninfo_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `loai` varchar(100) NOT NULL,
  `giatien` int(11) NOT NULL DEFAULT 0,
  `ngaytao` datetime DEFAULT current_timestamp(),
  `ngaycapnhat` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ghichu` text DEFAULT NULL,
  `trangthai` enum('success','pending','failed') NOT NULL DEFAULT 'pending',
  `giatri` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_settings`
--

CREATE TABLE `ws_settings` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT 'Hệ Thống WusTeam',
  `keywords` text DEFAULT NULL,
  `favicon` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `black-ip` text DEFAULT NULL,
  `author` varchar(255) DEFAULT '0',
  `footer` text DEFAULT NULL,
  `bao-tri` int(11) DEFAULT 0,
  `name-site` varchar(255) NOT NULL DEFAULT 'WusTeam',
  `version-code` varchar(11) NOT NULL,
  `zalo` varchar(200) NOT NULL,
  `facebook` varchar(255) NOT NULL,
  `telegram` varchar(220) NOT NULL,
  `og:image` varchar(255) NOT NULL,
  `boxchat` varchar(200) NOT NULL DEFAULT 'https://thanhdieu.com',
  `backupdb` int(11) NOT NULL DEFAULT 1,
  `id-geetest` varchar(255) NOT NULL DEFAULT '0',
  `key-geetest` varchar(255) NOT NULL DEFAULT '0',
  `min-nap` int(11) NOT NULL,
  `partner-id` varchar(255) NOT NULL,
  `partner-key` varchar(255) DEFAULT NULL,
  `is-modal` int(11) NOT NULL,
  `is-log` tinyint(1) NOT NULL DEFAULT 0,
  `modal-content` mediumtext NOT NULL,
  `cache` varchar(255) NOT NULL DEFAULT '1.1.1',
  `key-aes` varchar(255) NOT NULL,
  `navbar-logo` varchar(255) NOT NULL,
  `cuphap-naptien` varchar(255) NOT NULL DEFAULT 'WSNAPTIEN',
  `giataobill` int(11) NOT NULL DEFAULT 0,
  `limit-bill` int(11) NOT NULL DEFAULT 1,
  `time-bill` varchar(255) NOT NULL DEFAULT '0',
  `loader` int(11) NOT NULL DEFAULT 1,
  `mail-user` varchar(255) NOT NULL,
  `mail-pass` varchar(255) NOT NULL,
  `anti-spam` tinyint(1) NOT NULL DEFAULT 1,
  `https` tinyint(1) NOT NULL DEFAULT 0,
  `fuck-devtools` int(11) NOT NULL DEFAULT 0,
  `limit-account` int(11) NOT NULL DEFAULT 0,
  `auto-delete` int(11) NOT NULL DEFAULT 3,
  `khuyen-mai` int(11) NOT NULL DEFAULT 0,
  `giataogiayto` varchar(255) NOT NULL DEFAULT 'vip1',
  `is-captcha` tinyint(1) NOT NULL DEFAULT 1,
  `api-service-social` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ws_settings`
--

INSERT INTO `ws_settings` (`id`, `title`, `keywords`, `favicon`, `description`, `black-ip`, `author`, `footer`, `bao-tri`, `name-site`, `version-code`, `zalo`, `facebook`, `telegram`, `og:image`, `boxchat`, `backupdb`, `id-geetest`, `key-geetest`, `min-nap`, `partner-id`, `partner-key`, `is-modal`, `is-log`, `modal-content`, `cache`, `key-aes`, `navbar-logo`, `cuphap-naptien`, `giataobill`, `limit-bill`, `time-bill`, `loader`, `mail-user`, `mail-pass`, `anti-spam`, `https`, `fuck-devtools`, `limit-account`, `auto-delete`, `khuyen-mai`, `giataogiayto`, `is-captcha`, `api-service-social`) VALUES
(1, 'Dịch Vụ Fake Bill Online để sống ảo', 'billtuongtacviet.site, fakebill, billtuongtacviet, tuongtacviet', '/public/src/vtd/img/logo.png', 'Trang fake bill Vietinbank, Mbbank, Momo, Vietcombank và nhiều ngân hàng khác', '', 'Píng', '© 2024, Píng. All Rights Reserved.', 0, 'Fakebill Lavender sống ảo', '6.0.2', 'https://zalo.me/971523498616', 'https://facebook.com', 'https://t.me/ZhaoYun_92', '/public/src/vtd/img/banner.png', '', 0, 'ef1a357fc3d8ddf3ad04455aee36e765', 'b800b1a67ce7974200eff0c64455fc7a', 10000, '0', '', 0, 1, ' <b class=\"text-red-800\">💥 Kể từ ngày 09/08 mõi tài khoản sẽ nhận được <?=$TD->Setting(\'limit-bill\')?>\n                    lần tạo bill miễn phí hằng ngày!<br /><br />\n                    ✅ Những thành viên không có gói VIP hoặc không nạp tiền, nền tảng sẽ hiện quảng cáo.<br><br />\n                    🤙 Để biết thêm về bản cập nhật này vui lòng xem thêm: <a href=\"https://t.me/wus_team\">Tại đây</a>\n                </b>', '6.1.14', '1fba89cc63a79f16d3be6d58', 'https://i.imgur.com/lCA1lVI.png', 'WSNAPTIEN', 10000, 0, '0', 0, 'ws.thanhdieu@gmail.com', '', 1, 0, 0, 0, 7, 0, 'vip3', 0, 'https://tamhoangtu.com/api/v2');

-- --------------------------------------------------------

--
-- Table structure for table `ws_spamsms`
--

CREATE TABLE `ws_spamsms` (
  `spamsms_id` int(11) NOT NULL,
  `taikhoan` varchar(255) NOT NULL,
  `sodienthoai` varchar(20) NOT NULL,
  `giatien` int(11) NOT NULL DEFAULT 0,
  `maychu` varchar(255) NOT NULL,
  `thoigian` datetime NOT NULL DEFAULT current_timestamp(),
  `thoigiancho` datetime DEFAULT current_timestamp(),
  `trangthai` varchar(20) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_subdomain`
--

CREATE TABLE `ws_subdomain` (
  `domain_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `ten_mien` varchar(255) NOT NULL,
  `hauto` varchar(255) NOT NULL,
  `loai` varchar(50) NOT NULL,
  `gia_tri` varchar(255) NOT NULL,
  `ngaytao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngaycapnhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `trangthai` enum('active','banned','pending') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ws_transfer`
--

CREATE TABLE `ws_transfer` (
  `transfer_id` int(11) NOT NULL,
  `stk` varchar(255) NOT NULL,
  `chutaikhoan` varchar(255) NOT NULL,
  `nganhang` varchar(255) NOT NULL,
  `logo` varchar(255) NOT NULL,
  `callback` text DEFAULT NULL,
  `kieubank` enum('tudong','thucong') NOT NULL DEFAULT 'thucong'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `idx_username` (`username`);

--
-- Indexes for table `ws_dsgoi`
--
ALTER TABLE `ws_dsgoi`
  ADD PRIMARY KEY (`dsgoi_id`);

--
-- Indexes for table `ws_freebill`
--
ALTER TABLE `ws_freebill`
  ADD PRIMARY KEY (`freebill_id`);

--
-- Indexes for table `ws_history_bank`
--
ALTER TABLE `ws_history_bank`
  ADD PRIMARY KEY (`bank_id`);

--
-- Indexes for table `ws_history_card`
--
ALTER TABLE `ws_history_card`
  ADD PRIMARY KEY (`card_id`),
  ADD KEY `taikhoan` (`taikhoan`);

--
-- Indexes for table `ws_history_fakebill`
--
ALTER TABLE `ws_history_fakebill`
  ADD PRIMARY KEY (`fakebill_id`);

--
-- Indexes for table `ws_history_products`
--
ALTER TABLE `ws_history_products`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `fk_taikhoan` (`taikhoan`);

--
-- Indexes for table `ws_limitbill`
--
ALTER TABLE `ws_limitbill`
  ADD PRIMARY KEY (`limitbill_id`),
  ADD KEY `fk_taikhoan` (`taikhoan`);

--
-- Indexes for table `ws_logs`
--
ALTER TABLE `ws_logs`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `ws_newfeeds`
--
ALTER TABLE `ws_newfeeds`
  ADD PRIMARY KEY (`newfeeds_id`);

--
-- Indexes for table `ws_otpmailler`
--
ALTER TABLE `ws_otpmailler`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`);

--
-- Indexes for table `ws_plans`
--
ALTER TABLE `ws_plans`
  ADD PRIMARY KEY (`plans_id`);

--
-- Indexes for table `ws_products`
--
ALTER TABLE `ws_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_id` (`id`);

--
-- Indexes for table `ws_ref`
--
ALTER TABLE `ws_ref`
  ADD PRIMARY KEY (`ref_id`),
  ADD KEY `nguoigioithieu` (`nguoigioithieu`),
  ADD KEY `nguoiduocgioithieu` (`nguoiduocgioithieu`);

--
-- Indexes for table `ws_rsakey`
--
ALTER TABLE `ws_rsakey`
  ADD PRIMARY KEY (`rsa_id`);

--
-- Indexes for table `ws_scaninfo`
--
ALTER TABLE `ws_scaninfo`
  ADD PRIMARY KEY (`scaninfo_id`),
  ADD KEY `username` (`username`);

--
-- Indexes for table `ws_settings`
--
ALTER TABLE `ws_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ws_spamsms`
--
ALTER TABLE `ws_spamsms`
  ADD PRIMARY KEY (`spamsms_id`);

--
-- Indexes for table `ws_subdomain`
--
ALTER TABLE `ws_subdomain`
  ADD PRIMARY KEY (`domain_id`),
  ADD KEY `username` (`username`);

--
-- Indexes for table `ws_transfer`
--
ALTER TABLE `ws_transfer`
  ADD PRIMARY KEY (`transfer_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ws_dsgoi`
--
ALTER TABLE `ws_dsgoi`
  MODIFY `dsgoi_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `ws_freebill`
--
ALTER TABLE `ws_freebill`
  MODIFY `freebill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_history_bank`
--
ALTER TABLE `ws_history_bank`
  MODIFY `bank_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_history_card`
--
ALTER TABLE `ws_history_card`
  MODIFY `card_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_history_fakebill`
--
ALTER TABLE `ws_history_fakebill`
  MODIFY `fakebill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `ws_history_products`
--
ALTER TABLE `ws_history_products`
  MODIFY `history_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_limitbill`
--
ALTER TABLE `ws_limitbill`
  MODIFY `limitbill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_logs`
--
ALTER TABLE `ws_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ws_newfeeds`
--
ALTER TABLE `ws_newfeeds`
  MODIFY `newfeeds_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `ws_otpmailler`
--
ALTER TABLE `ws_otpmailler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ws_plans`
--
ALTER TABLE `ws_plans`
  MODIFY `plans_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_products`
--
ALTER TABLE `ws_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_ref`
--
ALTER TABLE `ws_ref`
  MODIFY `ref_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_rsakey`
--
ALTER TABLE `ws_rsakey`
  MODIFY `rsa_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ws_scaninfo`
--
ALTER TABLE `ws_scaninfo`
  MODIFY `scaninfo_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_settings`
--
ALTER TABLE `ws_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ws_spamsms`
--
ALTER TABLE `ws_spamsms`
  MODIFY `spamsms_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_subdomain`
--
ALTER TABLE `ws_subdomain`
  MODIFY `domain_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ws_transfer`
--
ALTER TABLE `ws_transfer`
  MODIFY `transfer_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ws_history_card`
--
ALTER TABLE `ws_history_card`
  ADD CONSTRAINT `ws_history_card_ibfk_1` FOREIGN KEY (`taikhoan`) REFERENCES `users` (`username`);

--
-- Constraints for table `ws_limitbill`
--
ALTER TABLE `ws_limitbill`
  ADD CONSTRAINT `fk_taikhoan` FOREIGN KEY (`taikhoan`) REFERENCES `users` (`username`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ws_otpmailler`
--
ALTER TABLE `ws_otpmailler`
  ADD CONSTRAINT `ws_otpmailler_ibfk_1` FOREIGN KEY (`username`) REFERENCES `users` (`username`) ON DELETE CASCADE;

--
-- Constraints for table `ws_ref`
--
ALTER TABLE `ws_ref`
  ADD CONSTRAINT `ws_ref_ibfk_1` FOREIGN KEY (`nguoigioithieu`) REFERENCES `users` (`username`),
  ADD CONSTRAINT `ws_ref_ibfk_2` FOREIGN KEY (`nguoiduocgioithieu`) REFERENCES `users` (`username`);

--
-- Constraints for table `ws_scaninfo`
--
ALTER TABLE `ws_scaninfo`
  ADD CONSTRAINT `ws_scaninfo_ibfk_1` FOREIGN KEY (`username`) REFERENCES `users` (`username`);

--
-- Constraints for table `ws_subdomain`
--
ALTER TABLE `ws_subdomain`
  ADD CONSTRAINT `ws_subdomain_ibfk_1` FOREIGN KEY (`username`) REFERENCES `users` (`username`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
