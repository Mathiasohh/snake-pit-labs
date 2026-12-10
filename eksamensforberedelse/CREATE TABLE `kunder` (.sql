CREATE TABLE `kunder` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `navn` text NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
