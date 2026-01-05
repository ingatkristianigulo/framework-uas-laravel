/*
 Navicat Premium Data Transfer

 Source Server         : laravel_3
 Source Server Type    : MySQL
 Source Server Version : 80030 (8.0.30)
 Source Host           : localhost:3306
 Source Schema         : pbo_uas

 Target Server Type    : MySQL
 Target Server Version : 80030 (8.0.30)
 File Encoding         : 65001

 Date: 05/01/2026 11:02:52
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cache
-- ----------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache`  (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cache
-- ----------------------------

-- ----------------------------
-- Table structure for cache_locks
-- ----------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks`  (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cache_locks
-- ----------------------------

-- ----------------------------
-- Table structure for carousel
-- ----------------------------
DROP TABLE IF EXISTS `carousel`;
CREATE TABLE `carousel`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `heading` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `desc` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of carousel
-- ----------------------------
INSERT INTO `carousel` VALUES (1, 'Ebi Furai (Japanese Deep-fried Shrimp with Panko).jpg', 'Ebi Furai Japanese', 'Ebi Furai (エビフライ) is a popular Japanese dish consisting of deep-fried shrimp (ebi means shrimp/prawn, and furai means fry). It is a classic example of yōshoku (Western-style Japanese cuisine) that has been fully adopted into the national food culture.');
INSERT INTO `carousel` VALUES (2, '🧀Tagliatelle Alfredo 🧀.jpg', 'Tagliatelle Alfredo', 'Pure, velvety comfort. Fresh tagliatelle pasta enveloped in our signature creamy sauce, crafted with sweet butter, rich cream, and mounds of aged Parmesan. A truly unforgettable classic.');
INSERT INTO `carousel` VALUES (3, 'Tasty and juicy steak and asparagus half fried in a frying pan _ Premium AI-generated image.jpg', 'The Signature Grill Plate', 'a premium cut of steak, grilled to perfect doneness with captivating smoky grill marks and an interior that remains exceptionally juicy and tender. Each slice is crowned with a generous dollop of rich herb butter, guaranteeing an explosion of savory flavor in every bite.');
INSERT INTO `carousel` VALUES (4, 'Tiramisu.jpg', 'Tiramisu', 'The true magic lies in our filling: a decadent, thick, and perfectly aerated Zabaglione cream folded with the finest, velvety Italian Mascarpone cheese. This cloud-like mixture is subtly enhanced with a hint of premium Marsala wine or rum, adding complexity and depth without overwhelming the delicate flavor.');

-- ----------------------------
-- Table structure for carousels
-- ----------------------------
DROP TABLE IF EXISTS `carousels`;
CREATE TABLE `carousels`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of carousels
-- ----------------------------

-- ----------------------------
-- Table structure for failed_jobs
-- ----------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `failed_jobs_uuid_unique`(`uuid` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of failed_jobs
-- ----------------------------

-- ----------------------------
-- Table structure for job_batches
-- ----------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `cancelled_at` int NULL DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of job_batches
-- ----------------------------

-- ----------------------------
-- Table structure for jobs
-- ----------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED NULL DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `jobs_queue_index`(`queue` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of jobs
-- ----------------------------

-- ----------------------------
-- Table structure for menu
-- ----------------------------
DROP TABLE IF EXISTS `menu`;
CREATE TABLE `menu`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `price` decimal(10, 2) NULL DEFAULT NULL,
  `img` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of menu
-- ----------------------------
INSERT INTO `menu` VALUES (1, 'Garlic Herb Chicken & Carrot Plate', 'main dishes', 'A delightful and healthy meal featuring tender chicken breasts and sweet roasted baby carrots, coated in a fragrant garlic and herb mixture.', 20.00, 'main_dishes/Garlic Herb Chicken & Carrot Plate.jpg');
INSERT INTO `menu` VALUES (2, 'Delicious Garlic Butter Salmon in Minutes', 'main dishes', 'Garlic butter salmon is a quick and flavorful dish that brings together tender salmon fillets and a rich, aromatic garlic butter sauce. Perfect for busy weeknights or special occasions.', 25.00, 'main_dishes/Delicious Garlic Butter Salmon in Minutes.jpg');
INSERT INTO `menu` VALUES (3, 'Pan-Seared Salmon with Spinach and Sweet Corn Puree', 'main dishes', 'Lush salmon, wilted spinach and vibrant sweet corn puree.', 20.00, 'main_dishes/Pan-Seared Salmon with Spinach and Sweet Corn Puree.jpg');
INSERT INTO `menu` VALUES (4, 'Spinach & Cranberry Stuffed Chicken Breasts', 'main dishes', 'This flavorful dish features juicy chicken breasts stuffed with a savory mixture of spinach, cream cheese, and tart cranberries, delivering a delightful mix of textures and tastes.', 15.00, 'main_dishes/Elevate Dinner With Spinach & Cranberry Stuffed Chicken Breasts.jpg');
INSERT INTO `menu` VALUES (5, 'Romantic Filet Mignon with Creamy Peppercorn Sauce', 'main dishes', 'Romantic Filet Mignon with Creamy Peppercorn Sauce\r\nFall in love with every bite of this Romantic Filet Mignon— a dreamy dish perfect for special moments.', 30.00, 'main_dishes/Romantic Filet Mignon with Creamy Peppercorn Sauce.jpg');
INSERT INTO `menu` VALUES (6, 'Buffalo Cauliflower Steak ', 'main dishes', 'Savor the bold flavor of buffalo cauliflower steaks with smoky spices, tangy sauce, and a creamy vegan ranch drizzle', 18.00, 'main_dishes/Buffalo Cauliflower Steak Recipe - Air Fryer Baked - MushroomSalus.jpg');
INSERT INTO `menu` VALUES (7, 'Greek Bruschetta', 'appetizer', 'This Greek Bruschetta is a combination of a Greek Salad and Bruschetta!', 10.00, 'appetizer/Greek Bruschetta.jpg');
INSERT INTO `menu` VALUES (8, 'Bacon Wrapped Shrimp', 'appetizer', 'These crisp and sticky treats are perfect for a crowd ', 8.00, 'appetizer/Bacon Wrapped Shrimp Recipe.jpg');
INSERT INTO `menu` VALUES (9, 'Baked Swordfish', 'appetizer', 'Juicy, oven-baked swordfish steaks brushed with olive oil, garlic, oregano, and lemon', 10.00, 'appetizer/Baked Swordfish Recipe (Make It Perfect in 20 Minutes!).jpg');
INSERT INTO `menu` VALUES (10, 'Coconut Shrimp', 'appetizer', 'Thinking about the tasty crunch makes our mouths water.', 11.00, 'appetizer/Coconut Shrimp.jpg');
INSERT INTO `menu` VALUES (11, 'Blue Cheese Stuffed Pears', 'appetizer', 'A delicious blend of sweet pears, tangy blue cheese, and crunchy walnuts, drizzled with honey', 10.00, 'appetizer/Elegant Blue Cheese Stuffed Pears Recipe - Savory Splash.jpg');
INSERT INTO `menu` VALUES (12, 'Mediterranean Mezze Tapas Platter', 'appetizer', 'The Mediterranean Mezze Tapas Platter is a vibrant, shareable appetizer that combines creamy hummus, tangy tzatziki, crisp cucumbers, cherry tomatoes, roasted peppers, artichokes, olives, and crumbled feta', 22.00, 'appetizer/Mediterranean Mezze Tapas Platter – Easy Shareable Appetizer for Parties & Light Meals.jpg');
INSERT INTO `menu` VALUES (13, 'Nutella Tiramisu Cups', 'desserts', 'These Nutella Tiramisu Cups are the cutest (and tastiest) way to enjoy your favorite dessert', 5.00, 'desserts/Nutella Tiramisu Cups_ Perfect Mini Treats for Any Occasion.jpg');
INSERT INTO `menu` VALUES (14, 'Blueberry Peach Crumble', 'desserts', 'This Blueberry Peach Crumble is a refined take on a rustic classic, featuring golden cinnamon crumble, bubbling blueberry-peach filling, and a silky honey mascarpone quenelle', 6.00, 'desserts/Blueberry Peach Crumble _ Rustic Elegance in a Fine Dining Dessert.jpg');
INSERT INTO `menu` VALUES (15, 'Raspberry Cream Napoleons', 'desserts', 'These raspberry cream napoleons may look fancy, but they’re incredibly easy to make! Layers of buttery, crisp pastry are filled with rich cream and topped with fresh raspberries. It’s the perfect blend of textures—light, creamy, and a little bit crunchy', 7.00, 'desserts/Raspberry Cream Napoleons_ Fancy Yet Easy Dessert Recipe.jpg');
INSERT INTO `menu` VALUES (16, 'Cheesecake', 'desserts', 'Cheesecake is a classic dessert renowned for its rich, creamy texture and diverse flavors', 9.00, 'desserts/13 Delicious Cheesecake Recipes to Make at Home.jpg');
INSERT INTO `menu` VALUES (17, 'Black Forest Cupcakes', 'desserts', 'Tired of dry cupcakes? These black forest cupcakes with cherry compote are soft, rich, and full of flavor', 5.00, 'desserts/Black Forest Cupcakes.jpg');
INSERT INTO `menu` VALUES (18, 'Chocolate Greek Yogurt Pancakes', 'desserts', 'Light, fluffy and packed with chocolate flavour, these Greek Yoghurt Chocolate Pancakes', 12.00, 'desserts/Chocolate Greek Yoghurt Pancakes - The Delicious plate.jpg');
INSERT INTO `menu` VALUES (19, 'Korean Green Plum (Maesil) Iced Tea', 'drinks', 'Korean Green Plum Maesil Ice Tea! Perfectly sweet with herbal notes, just what you need for a chill Saturday', 3.00, 'drink/Korean Green Plum (Maesil) Iced Tea Recipe _ The Feedfeed.jpg');
INSERT INTO `menu` VALUES (20, 'Caramel Pumpkin Spice Iced Coffee Magic', 'drinks', 'Struggling with a boring iced coffee routine? Try Caramel Pumpkin Spice Iced Coffee for an ice cold coffee twist that brightens your morning', 4.00, 'drink/Caramel Pumpkin Spice Iced Coffee Magic.jpg');
INSERT INTO `menu` VALUES (21, 'Caramel Latte', 'drinks', 'Rich, creamy, and dripping with caramel swirls', 3.49, 'drink/Caramel Latte (Instant Espresso Edition) - The Comfort Spoon.jpg');
INSERT INTO `menu` VALUES (22, 'Vodka Sangria', 'drinks', 'Refreshing Vodka Sangria: Perfect Blend of Fruit and Spirits', 7.39, 'drink/Vodka Sangria.jpg');
INSERT INTO `menu` VALUES (23, 'Sake Sangria', 'drinks', 'A delightful twist on the classic Spanish punch, Sake Sangria combines the delicate flavors of Japanese sake with fresh fruits and a touch of sweetness', 6.00, 'drink/Sake Sangria.jpg');
INSERT INTO `menu` VALUES (24, 'Virgin Mojito', 'drinks', 'A refreshing, non-alcoholic drink made with fresh mint, lime, sugar, and sparkling water', 3.49, 'drink/Virgin Mojito [10 Minutes] - Chasety.jpg');

-- ----------------------------
-- Table structure for menus
-- ----------------------------
DROP TABLE IF EXISTS `menus`;
CREATE TABLE `menus`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of menus
-- ----------------------------

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of migrations
-- ----------------------------
INSERT INTO `migrations` VALUES (13, '0001_01_01_000000_create_users_table', 1);
INSERT INTO `migrations` VALUES (14, '0001_01_01_000001_create_cache_table', 1);
INSERT INTO `migrations` VALUES (15, '0001_01_01_000002_create_jobs_table', 1);
INSERT INTO `migrations` VALUES (16, '2025_12_03_121434_create_carousels_table', 1);
INSERT INTO `migrations` VALUES (17, '2025_12_07_141116_create_menus_table', 1);
INSERT INTO `migrations` VALUES (18, '2025_12_16_064550_create_reservations_table', 1);
INSERT INTO `migrations` VALUES (19, '2025_12_29_130900_add_status_to_reservations_table', 2);

-- ----------------------------
-- Table structure for password_reset_tokens
-- ----------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens`  (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of password_reset_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for reservation
-- ----------------------------
DROP TABLE IF EXISTS `reservation`;
CREATE TABLE `reservation`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `phoneNumber` int NULL DEFAULT NULL,
  `guest` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `date` datetime NULL DEFAULT NULL,
  `time` time NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of reservation
-- ----------------------------

-- ----------------------------
-- Table structure for reservations
-- ----------------------------
DROP TABLE IF EXISTS `reservations`;
CREATE TABLE `reservations`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` int NOT NULL,
  `guest` int NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_status` enum('paid','unpaid') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `reservation_status` enum('ongoing','finished') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ongoing',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of reservations
-- ----------------------------
INSERT INTO `reservations` VALUES (29, 4, 'timoy', 'timoy21@gmail.com', '1212', 12121212, 2, '0012-12-12', '12:12:00', 'au ah', '2025-12-29 14:48:40', '2025-12-29 15:07:52', 'paid', 'finished');
INSERT INTO `reservations` VALUES (30, 1, 'toto', 'tommysatrio36@gmail.com', '1212', 31313, 5, '0012-12-12', '12:12:00', NULL, '2025-12-29 14:58:00', '2025-12-29 15:07:29', 'paid', 'finished');
INSERT INTO `reservations` VALUES (33, 1, 'tutut', 'tommysatrio36@gmail.com', '123123', 13513, 5, '2344-12-12', '12:12:00', '123123123', '2025-12-29 15:08:17', '2025-12-29 15:08:17', 'unpaid', 'ongoing');
INSERT INTO `reservations` VALUES (34, 7, 'ryu', 'ryuzen@gmail.com', '123123', 12121212, 3, '2025-12-12', '18:00:00', NULL, '2026-01-05 01:55:27', '2026-01-05 02:07:03', 'paid', 'finished');

-- ----------------------------
-- Table structure for sessions
-- ----------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NULL DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sessions_user_id_index`(`user_id` ASC) USING BTREE,
  INDEX `sessions_last_activity_index`(`last_activity` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sessions
-- ----------------------------
INSERT INTO `sessions` VALUES ('7hTV51PXDkCjq2yvSywA0RuaEIcKVJBEL6MYBvim', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiV1hXNTZUWUpzNFlKRGNMZ042ckxnamdyRWtmV0dIb2RJNUJVSFpDMiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765869724);

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `users_email_unique`(`email` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'tommy', 'tommysatrio36@gmail.com', NULL, '$2y$12$euTuNkIYrHWmMl9kDT0YyOrn6Gmjeq19tpWaTdAGYqOJo2lEO8YGq', NULL, '2025-12-28 13:31:48', '2025-12-29 11:04:13', 'admin');
INSERT INTO `users` VALUES (2, 'qwqw', 'asd@gmail.com', NULL, '$2y$12$OqHFIMw8l8Wim.85gi0YxeuJe2npJyjvbI0JHtTHHR3ZoPsquqvja', NULL, '2025-12-28 15:46:38', '2025-12-28 15:46:38', 'user');
INSERT INTO `users` VALUES (3, 'erin', 'asdas@gmail.com', NULL, '$2y$12$B1Dmu9QiqeELbSU9oJ6wXuJ5oq40uCtaVY9C5vT.2Sat2FMTWWfim', NULL, '2025-12-28 18:12:56', '2025-12-28 18:12:56', 'user');
INSERT INTO `users` VALUES (4, 'timoy', 'timoy21@gmail.com', NULL, '$2y$12$rWRxDqLTp2P5yUvJOPL5o.lHc79blWdxY5Tw0BdgvSDwdkeZ0Kebe', NULL, '2025-12-29 14:18:52', '2025-12-29 14:22:15', 'user');
INSERT INTO `users` VALUES (5, 'toto', 'toto19@gmail.com', NULL, '$2y$12$S0/oAU73bwuk3Sy/gnaNGONv2VY7Wd6CwGNFkaaGwbmEPed2Tyz1C', NULL, '2025-12-29 14:49:09', '2025-12-29 14:49:09', 'user');
INSERT INTO `users` VALUES (6, 'tutut', 'tutut33@gmail.com', NULL, '$2y$12$k7zGpCw1fYA5Q50cm9Di8epebKtnhSzpcfsRW43DLj.6mwtcwkFLe', NULL, '2025-12-29 15:06:57', '2025-12-29 15:09:22', 'user');
INSERT INTO `users` VALUES (7, 'ryu', 'ryuzen@gmail.com', NULL, '$2y$12$4wc9iuI4xIUOOYvfUll9T.PeOYJAx3DnrSwHR9gBea1ywrRre82q.', NULL, '2026-01-05 01:54:15', '2026-01-05 01:54:15', 'user');

SET FOREIGN_KEY_CHECKS = 1;
