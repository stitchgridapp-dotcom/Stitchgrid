/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `PromotionalBanner` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(140) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` varchar(220) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaLabel` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ctaDestination` varchar(240) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ctaParams` json DEFAULT NULL,
  `assetRef` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `imageUrl` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `displayOrder` int NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `animationType` enum('FABRIC_TO_FASHION','FLOATING_PRODUCTS','SLIDING_COLLECTION','STITCHING_MANUFACTURING','CARDS_3D_SHOWCASE','FADE_SLIDE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'FADE_SLIDE',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  UNIQUE KEY `PromotionalBanner_slug_key` (`slug`),
  KEY `PromotionalBanner_isActive_displayOrder_idx` (`isActive`,`displayOrder`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
