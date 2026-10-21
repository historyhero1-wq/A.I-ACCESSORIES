-- ==========================================================================
-- A.I MOBILE ACCESSORIES - OFFICIAL PRODUCTION DATABASE SCHEMA & SEED DATA
-- Compatible with: Hostinger MySQL 5.7+ / 8.0+ & MariaDB 10.4+ (XAMPP)
-- 100% Error-Free: No hardcoded database names or restricted commands
-- ==========================================================================

-- If importing in local XAMPP from scratch, first create and select your database:
-- CREATE DATABASE IF NOT EXISTS `RCA` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE `RCA`;

SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET time_zone = '+00:00';

-- --------------------------------------------------------
-- Table structure for `admins`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `admins`;
CREATE TABLE `admins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('superadmin','manager') DEFAULT 'manager',
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Seed default Admin Account
INSERT INTO `admins` (`name`, `email`, `password`, `role`, `created_at`) VALUES
('A.I Mobile Accessories Admin', 'rims@gmail.com', '$2y$10$NvEOmJiHxyJx1s.g1S.ep.G1CeoSZn2QEEy7n8OcjfYFXE2w2c80m', 'superadmin', NOW()),
('Super Admin', 'admin@aimobileaccessories.com', '$2y$10$NvEOmJiHxyJx1s.g1S.ep.G1CeoSZn2QEEy7n8OcjfYFXE2w2c80m', 'superadmin', NOW());

-- --------------------------------------------------------
-- Table structure for `categories`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `show_on_home` tinyint(1) NOT NULL DEFAULT 0,
  `home_sort_order` int(11) NOT NULL DEFAULT 0,
  `image` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Seed data for table `categories`
INSERT INTO `categories` (`id`, `name`, `slug`, `parent_id`, `show_on_home`, `home_sort_order`, `image`) VALUES
('1', 'Phone Covers', 'phone-covers', NULL, '1', '1', 'https://images.unsplash.com/photo-1616348436168-de43ad0db179?w=400&q=80'),
('2', 'Chargers', 'chargers', NULL, '1', '2', 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400&q=80'),
('3', 'USB Cables', 'usb-cables', NULL, '1', '3', 'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=400&q=80'),
('4', 'Earbuds', 'earbuds', NULL, '1', '4', 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=400&q=80'),
('5', 'Power Banks', 'power-banks', NULL, '1', '5', 'https://images.unsplash.com/photo-1609592424216-2ea3f4e14cd9?w=400&q=80'),
('6', 'Screen Protectors', 'screen-protectors', NULL, '1', '6', 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400&q=80'),
('7', 'Hands-free', 'hands-free', NULL, '1', '7', 'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=400&q=80'),
('8', 'Car Accessories', 'car-accessories', NULL, '0', '8', 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=400&q=80'),
('9', 'New Arrivals', 'new-arrivals', NULL, '1', '9', NULL),
('10', 'Best Sellers', 'best-sellers', NULL, '1', '10', NULL);

-- --------------------------------------------------------
-- Table structure for `products`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `long_description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `original_price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `video` varchar(500) DEFAULT NULL,
  `video_position` int(11) NOT NULL DEFAULT 2,
  `colors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`colors`)),
  `is_active` tinyint(1) DEFAULT 1,
  `is_sold_out` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Seed data for table `products`
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `long_description`, `price`, `original_price`, `stock`, `images`, `video`, `video_position`, `colors`, `is_active`, `is_sold_out`, `created_at`) VALUES
('1', '9', 'iPhone 15 Pro Matte Black Cover', 'iphone-15-pro-matte-black', 'Premium matte silicone cover for iPhone 15 Pro.', 'Premium matte silicone back cover for iPhone 15 Pro. Full camera protection, anti-fingerprint coating. Slim and lightweight design.', '450.00', '599.00', '50', '[\"https:\\/\\/images.unsplash.com\\/photo-1616348436168-de43ad0db179?w=600&q=80\"]', NULL, '2', '[]', '1', '0', '2026-10-05 11:05:04'),
('2', '1', 'Samsung Galaxy S24 Clear Cover', 'samsung-s24-clear-cover', 'Crystal clear TPU cover for Samsung Galaxy S24.', 'Crystal clear transparent TPU cover for Samsung Galaxy S24. Show your phone original color while keeping it fully protected from scratches and drops.', '350.00', '499.00', '80', '[\"https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('3', '1', 'Vivo V30 Leather Flip Cover', 'vivo-v30-leather-flip', 'Stylish PU leather flip cover for Vivo V30.', 'Stylish PU leather flip cover for Vivo V30. Built-in card slot, kickstand function. Full 360 degree body protection.', '650.00', '899.00', '30', '[\"https://images.unsplash.com/photo-1567581935884-3349723552ca?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('4', '1', 'Oppo A78 Shockproof Armor Cover', 'oppo-a78-armor-cover', 'Military grade shockproof cover for Oppo A78.', 'Military grade shockproof armor cover for Oppo A78. Triple layer protection against drops and heavy impact. Raised edges protect camera and screen.', '550.00', '699.00', '40', '[\"https://images.unsplash.com/photo-1598327105854-c8674faddf79?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('5', '2', '65W GaN Fast Charger Type-C', 'gan-65w-fast-charger', '65W GaN technology fast charger with Type-C port.', '65W GaN technology fast charger. Smart IC chip prevents overheating and overcharging. Compatible with iPhone 15, Samsung, Oppo, Vivo, Xiaomi and all Type-C devices.', '1299.00', '1799.00', '25', '[\"https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('6', '2', '33W Android Fast Charger', '33w-android-fast-charger', '33W fast charger for Oppo, Vivo, Samsung, Tecno, Infinix.', '33W fast charger compatible with Oppo VOOC, Vivo FlashCharge, Samsung SuperFast, Tecno and Infinix. Universal USB-A port.', '799.00', '999.00', '60', '[\"https://images.unsplash.com/photo-1609592424216-2ea3f4e14cd9?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('7', '2', 'iPhone 20W PD Fast Charger', 'iphone-20w-pd-charger', '20W Power Delivery charger for iPhone 12/13/14/15.', '20W Power Delivery fast charger for iPhone 12, 13, 14, 15 series. Certified safe charging with overcharge protection. Compact design.', '899.00', '1199.00', '35', '[\"https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('8', '3', 'USB-C Braided Cable 1M 65W', 'usbc-braided-cable-1m', 'Premium braided USB-C cable 65W fast charging 1 meter.', 'Premium braided nylon USB-C to USB-C cable. Supports 65W fast charging and high speed data transfer. 10000+ bend lifespan. Tangle-free design.', '499.00', '699.00', '100', '[\"https://images.unsplash.com/photo-1583394838336-acd977736f90?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('9', '3', 'Lightning to USB-C Cable 1M', 'lightning-usbc-cable-1m', 'Fast charging Lightning cable for all iPhones 1 meter.', 'Fast charging Lightning to USB-C cable. Compatible with all iPhone models from iPhone 5 to 15. Durable and tangle-free braided design.', '599.00', '799.00', '75', '[\"https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('10', '3', '3-in-1 Universal Cable 2M', '3in1-universal-cable-2m', '3-in-1 Type-C Micro USB Lightning cable 2 meter.', 'Universal 3-in-1 charging cable. Type-C + Micro USB + Lightning connectors. 2 meter length. One cable charges all your devices.', '699.00', '999.00', '55', '[\"https://images.unsplash.com/photo-1593642632559-0c6d3fc62b89?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('11', '4', 'A6 Pro TWS Earbuds ANC', 'a6-pro-tws-anc-earbuds', 'True wireless earbuds with Active Noise Cancellation 30hr battery.', 'True wireless earbuds with Active Noise Cancellation and Environmental Noise Cancellation. 30 hour total battery with case. AAC audio codec for Hi-Fi sound.', '2499.00', '3499.00', '20', '[\"https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('12', '4', 'Basic TWS Earbuds 24hr Battery', 'basic-tws-earbuds-24hr', 'Affordable TWS earbuds 6hr playtime IPX4 water resistant.', 'Affordable true wireless earbuds with clear sound and deep bass. 6 hours playtime + 18 hours charging case. IPX4 water and sweat resistant. Perfect for daily use.', '999.00', '1499.00', '90', '[\"https://images.unsplash.com/photo-1484704849700-f032a568e944?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('13', '4', 'Premium Wireless Earbuds Pro', 'premium-wireless-earbuds-pro', 'Premium wireless earbuds touch controls 20hr total playback.', 'Premium wireless earbuds with touch controls. 20 hour total playback time. Crystal clear microphone for hands-free calls. Stylish compact charging case.', '1799.00', '2499.00', '30', '[\"https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('14', '5', '20000mAh Fast Power Bank 22.5W', '20000mah-fast-power-bank', '20000mAh power bank 22.5W fast charging dual output.', '20000mAh high capacity power bank with 22.5W fast charging output. Dual USB-A and USB-C ports. LED battery percentage indicator. Charges 3 devices simultaneously.', '2999.00', '3999.00', '15', '[\"https://images.unsplash.com/photo-1609592424216-2ea3f4e14cd9?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('15', '5', '10000mAh Slim Power Bank PD 20W', '10000mah-slim-power-bank-pd', 'Ultra slim 10000mAh power bank PD 20W LED display.', 'Ultra slim design 10000mAh power bank with PD 20W fast charging. Digital LED display shows exact battery percentage. Slim enough to fit in any pocket or bag.', '1799.00', '2399.00', '25', '[\"https://images.unsplash.com/photo-1598327105854-c8674faddf79?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('16', '6', 'iPhone 15 Pro Tempered Glass 9H', 'iphone-15-pro-tempered-glass', '9H hardness tempered glass for iPhone 15 Pro with kit.', '9H hardness certified tempered glass for iPhone 15 Pro. Oleophobic anti-fingerprint coating. Complete bubble-free installation kit included with alignment frame.', '349.00', '499.00', '120', '[\"https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('17', '6', 'Samsung S24 Ultra Full Glue Glass', 'samsung-s24-ultra-full-glue-glass', 'Full glue tempered glass for Samsung S24 Ultra curved.', 'Full glue tempered glass covers the entire curved Samsung S24 Ultra screen. Auto-alignment installation frame for perfect application every time.', '449.00', '599.00', '70', '[\"https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('18', '7', 'Type-C Wired Hands-free HD Mic', 'type-c-handsfree-hd-mic', 'Type-C wired earphones HD mic deep bass for Android.', 'Wired hands-free with Type-C connector. HD microphone for crystal clear calls. Deep bass and clear treble sound. Compatible with Samsung, Oppo, Vivo, Xiaomi Type-C phones.', '599.00', '799.00', '45', '[\"https://images.unsplash.com/photo-1484704849700-f032a568e944?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('19', '7', 'iPhone Lightning Wired Earphones', 'iphone-lightning-wired-earphones', 'Lightning wired earphones with mic for all iPhones.', 'Wired earphones with Lightning connector for all iPhones. Built-in inline microphone and volume control buttons. Clear sound quality.', '699.00', '999.00', '35', '[\"https://images.unsplash.com/photo-1484704849700-f032a568e944?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04'),
('20', '8', '360 Magnetic Car Phone Holder', '360-magnetic-car-phone-holder', '360 degree rotating magnetic car phone holder dashboard.', '360 degree rotating magnetic car phone holder. Extra strong magnet holds all phone sizes securely. Dashboard and windshield suction cup mount included. One hand operation.', '799.00', '1099.00', '40', '[\"https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=600&q=80\"]', NULL, '2', NULL, '1', '0', '2026-10-05 11:05:04');

-- --------------------------------------------------------
-- Table structure for `product_categories`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `product_categories`;
CREATE TABLE `product_categories` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  PRIMARY KEY (`product_id`,`category_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `product_categories_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_categories_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed data for table `product_categories`
INSERT INTO `product_categories` (`product_id`, `category_id`) VALUES
('1', '1'),
('1', '9'),
('2', '1'),
('3', '1'),
('4', '1'),
('5', '2'),
('5', '9'),
('6', '2'),
('6', '10'),
('7', '2'),
('8', '3'),
('8', '10'),
('9', '3'),
('10', '3'),
('11', '4'),
('11', '9'),
('12', '4'),
('12', '10'),
('13', '4'),
('14', '5'),
('14', '10'),
('15', '5'),
('15', '9'),
('16', '6'),
('16', '9'),
('17', '6'),
('18', '7'),
('18', '10'),
('19', '7'),
('20', '8');

-- --------------------------------------------------------
-- Table structure for `hero_banners`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `hero_banners`;
CREATE TABLE `hero_banners` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `label` varchar(200) NOT NULL DEFAULT '',
  `title` varchar(200) NOT NULL DEFAULT '',
  `title_line2` varchar(200) NOT NULL DEFAULT '',
  `subtitle` text DEFAULT NULL,
  `subtitle_highlight` text DEFAULT NULL,
  `primary_btn_text` varchar(100) NOT NULL DEFAULT 'SHOP NOW',
  `primary_btn_link` varchar(255) NOT NULL DEFAULT '/products',
  `secondary_btn_text` varchar(100) NOT NULL DEFAULT 'VIEW ALL',
  `secondary_btn_link` varchar(255) NOT NULL DEFAULT '/products',
  `image_url` varchar(500) NOT NULL DEFAULT '',
  `bg_color` varchar(50) NOT NULL DEFAULT '#f8f9fa',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Seed data for table `hero_banners`
INSERT INTO `hero_banners` (`id`, `label`, `title`, `title_line2`, `subtitle`, `subtitle_highlight`, `primary_btn_text`, `primary_btn_link`, `secondary_btn_text`, `secondary_btn_link`, `image_url`, `bg_color`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
('1', 'A.I MOBILE ACCESSORIES', 'Premium Mobile', 'Accessories', 'Chargers, covers, cables, earbuds & more —', 'best quality at unbeatable prices.', 'SHOP NOW', '/products', 'VIEW ALL', '/products', 'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?w=600&q=80', '#f8f9fa', '1', '1', '2026-10-05 12:00:53', '2026-10-05 12:00:53'),
('2', 'FAST CHARGING COLLECTION', 'Power Up', 'Faster Than Ever', 'High-speed chargers & cables —', 'compatible with all iPhone and Android devices.', 'SHOP NOW', '/products', 'EXPLORE', '/products', 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=600&q=80', '#f0f4ff', '2', '1', '2026-10-05 12:00:53', '2026-10-05 12:00:53'),
('3', 'PHONE PROTECTION', 'Protect Your', 'Phone In Style', 'Premium covers & screen guards —', 'for iPhone, Samsung, Vivo, Oppo & all brands.', 'SHOP NOW', '/products', 'EXPLORE', '/products', 'https://images.unsplash.com/photo-1616348436168-de43ad0db179?w=600&q=80', '#f8f9fa', '3', '1', '2026-10-05 12:00:53', '2026-10-05 12:00:53'),
('4', 'TRUE WIRELESS EARBUDS', 'Sound Like', 'Never Before', 'Premium earbuds & hands-free —', 'crystal clear sound with deep bass.', 'SHOP NOW', '/products', 'VIEW ALL', '/products', 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=600&q=80', '#fff8f0', '4', '1', '2026-10-05 12:00:53', '2026-10-05 12:00:53');

-- --------------------------------------------------------
-- Table structure for `settings`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(50) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Seed data for table `settings`
INSERT INTO `settings` (`id`, `setting_key`, `setting_value`, `updated_at`) VALUES
('1', 'commission_rate', '5', '2026-05-14 01:45:11'),
('2', 'min_payout_amount', '500', '2026-05-14 01:45:11'),
('3', 'currency', 'PKR', '2026-05-14 01:45:12'),
('4', 'sale_countdown_enabled', '1', '2026-05-14 20:13:06'),
('5', 'sale_countdown_ends_at', '2026-05-23T23:59', '2026-05-23 22:38:54'),
('28', 'store_name', 'A.I MOBILE ACCESSORIES', '2026-10-05 12:04:11'),
('29', 'store_tagline', 'Premium Quality Mobile Accessories & Gadgets', '2026-10-05 12:04:11'),
('30', 'contact_phone', '+92 317 7219621', '2026-10-05 12:04:11'),
('31', 'contact_whatsapp', '+923177219621', '2026-10-05 12:04:11'),
('32', 'contact_email', 'aimobileaccessories@gmail.com', '2026-10-05 12:04:11'),
('33', 'store_address', 'Shop #12, Ground Floor, Mobile Market, Lahore, Pakistan', '2026-10-05 12:04:11'),
('34', 'social_facebook', 'https://www.facebook.com/a.imobileaccessories', '2026-10-05 12:04:11'),
('35', 'social_instagram', 'https://www.instagram.com/invites/contact/?utm_source=ig_contact_invite&utm_medium=copy_link&utm_content=c3xugsz', '2026-10-05 12:04:11'),
('36', 'social_tiktok', 'https://www.tiktok.com/@a.imobileaccessories?_r=1&_t=ZS-9AFBJT504rm', '2026-10-05 12:04:11'),
('37', 'social_youtube', '', '2026-10-05 12:04:11'),
('38', 'shipping_fee', '0', '2026-10-05 12:04:12'),
('39', 'free_shipping_threshold', '2499', '2026-10-05 12:04:12'),
('40', 'estimated_delivery_days', '2 - 4 business days', '2026-10-05 12:04:12'),
('41', 'delivery_notice', 'Free shipping on orders above Rs. 2,499. Cash on Delivery available nationwide.', '2026-10-05 12:04:12'),
('43', 'currency_symbol', 'Rs.', '2026-10-05 12:04:12'),
('44', 'announcement_enabled', '1', '2026-10-05 12:04:12'),
('45', 'announcement_text', '⚡ FREE DELIVERY ON ORDERS OVER RS. 2,499 | CASH ON DELIVERY NATIONWIDE', '2026-10-05 12:04:12'),
('46', 'announcement_link', '/products', '2026-10-05 12:04:12'),
('47', 'policy_returns', 'Defective, damaged, or incorrectly delivered products may be returned or exchanged within 24 hours of delivery.\nProducts must be unused, undamaged, and in their original packaging with all accessories included.\nReturns are not accepted due to change of mind or personal preference.', '2026-10-05 12:04:12'),
('48', 'policy_shipping', 'We deliver across Pakistan within 2 to 4 business days via verified courier services.\nCash on Delivery (COD) is available nationwide.\nTracking details will be shared via SMS and WhatsApp once your order is dispatched.', '2026-10-05 12:04:12'),
('49', 'policy_warranty', 'Electronic accessories such as chargers, data cables, power banks, and earbuds must be tested immediately upon delivery.\nAny manufacturing defect must be reported within 24 hours.', '2026-10-05 12:04:12'),
('50', 'policy_privacy', 'Your privacy is strictly respected. Your name, address, contact numbers, and purchase history are kept secure and confidential.', '2026-10-05 12:04:12'),
('51', 'policy_terms', 'By placing an order on our store, you confirm the provided contact information and delivery address are accurate. Orders placed via COD must be accepted upon courier arrival.', '2026-10-05 12:04:12');

-- --------------------------------------------------------
-- Table structure for `users`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `resale_code` varchar(20) NOT NULL,
  `resale_balance` decimal(10,2) DEFAULT 0.00,
  `referred_by_id` int(11) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `resale_discount_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `resale_commission_percent` decimal(5,2) NOT NULL DEFAULT 5.00,
  `resale_code_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `resale_code` (`resale_code`),
  KEY `referred_by_id` (`referred_by_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`referred_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `orders`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `order_number` varchar(30) NOT NULL,
  `status` enum('pending','paid','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  `subtotal` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `shipping_address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`shipping_address`)),
  `referred_by_code` varchar(20) DEFAULT NULL,
  `commission_earned` decimal(10,2) DEFAULT 0.00,
  `resale_credited` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `referrer_user_id` int(11) DEFAULT NULL,
  `resale_discount_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `resale_discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `resale_commission_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `order_items`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `order_items`;
CREATE TABLE `order_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `product_name` varchar(200) NOT NULL,
  `color_name` varchar(100) DEFAULT NULL,
  `color_hex` varchar(20) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `payments`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `method` enum('card','bank_transfer','cod','resale_balance') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','completed','failed','refunded') DEFAULT 'pending',
  `transaction_id` varchar(100) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `checkout_drafts`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `checkout_drafts`;
CREATE TABLE `checkout_drafts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `draft_token` varchar(64) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `full_name` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `referral_code` varchar(40) DEFAULT NULL,
  `cart_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`cart_json`)),
  `cart_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('abandoned','converted') NOT NULL DEFAULT 'abandoned',
  `converted_order_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_checkout_drafts_token` (`draft_token`),
  KEY `idx_checkout_drafts_phone` (`phone`),
  KEY `idx_checkout_drafts_status_updated` (`status`,`updated_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `product_reviews`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `product_reviews`;
CREATE TABLE `product_reviews` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `reviewer` varchar(100) NOT NULL,
  `reviewer_email` varchar(150) NOT NULL,
  `review` text NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `status` enum('approved','pending') DEFAULT 'approved',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `visitor_sessions`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `visitor_sessions`;
CREATE TABLE `visitor_sessions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_uuid` varchar(100) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `referer_url` text DEFAULT NULL,
  `resale_code_used` varchar(20) DEFAULT NULL,
  `landing_page` varchar(255) DEFAULT NULL,
  `device_type` varchar(50) DEFAULT NULL,
  `browser` varchar(100) DEFAULT NULL,
  `os` varchar(100) DEFAULT NULL,
  `screen_resolution` varchar(50) DEFAULT NULL,
  `language` varchar(50) DEFAULT NULL,
  `timezone` varchar(100) DEFAULT NULL,
  `utm_source` varchar(100) DEFAULT NULL,
  `utm_medium` varchar(100) DEFAULT NULL,
  `utm_campaign` varchar(100) DEFAULT NULL,
  `page_count` int(11) DEFAULT 0,
  `total_duration` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `country` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `first_seen` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_seen` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ended_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_uuid` (`session_uuid`),
  KEY `idx_visitor_sessions_user` (`user_id`),
  KEY `idx_visitor_sessions_active` (`is_active`,`last_seen`),
  CONSTRAINT `visitor_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `page_views`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `page_views`;
CREATE TABLE `page_views` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `page_path` varchar(255) NOT NULL,
  `page_url` text DEFAULT NULL,
  `page_title` varchar(200) DEFAULT NULL,
  `referrer_url` text DEFAULT NULL,
  `stay_duration` int(11) DEFAULT 0,
  `entered_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_ping_at` timestamp NULL DEFAULT NULL,
  `exited_at` timestamp NULL DEFAULT NULL,
  `exit_type` enum('navigation','close','timeout') DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_page_views_session` (`session_id`),
  KEY `idx_page_views_user` (`user_id`),
  CONSTRAINT `page_views_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `visitor_sessions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `page_views_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `live_traffic`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `live_traffic`;
CREATE TABLE `live_traffic` (
  `session_id` int(11) NOT NULL,
  `last_ping_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `current_page` varchar(255) DEFAULT NULL,
  `current_page_title` varchar(200) DEFAULT NULL,
  `current_page_view_id` int(11) DEFAULT NULL,
  `is_logged_in` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`session_id`),
  CONSTRAINT `live_traffic_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `visitor_sessions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `visitor_events`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `visitor_events`;
CREATE TABLE `visitor_events` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` int(11) DEFAULT NULL,
  `page_view_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `event_type` varchar(50) NOT NULL,
  `event_name` varchar(100) DEFAULT NULL,
  `page_path` varchar(255) DEFAULT NULL,
  `event_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`event_data`)),
  `occurred_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `idx_visitor_events_session` (`session_id`),
  KEY `idx_visitor_events_page_view` (`page_view_id`),
  CONSTRAINT `visitor_events_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `visitor_sessions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `visitor_events_ibfk_2` FOREIGN KEY (`page_view_id`) REFERENCES `page_views` (`id`) ON DELETE SET NULL,
  CONSTRAINT `visitor_events_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for `resale_ledger`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `resale_ledger`;
CREATE TABLE `resale_ledger` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `type` enum('credit','debit') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `resale_ledger_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `resale_ledger_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

SET FOREIGN_KEY_CHECKS = 1;
