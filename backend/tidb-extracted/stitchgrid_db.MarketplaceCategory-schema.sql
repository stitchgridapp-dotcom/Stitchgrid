/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `MarketplaceCategory` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoryGroup` enum('SUPPLIER_SOURCING','PRODUCT_GARMENT') COLLATE utf8mb4_unicode_ci NOT NULL,
  `imageRef` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `displayOrder` int NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `filterType` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SUBCATEGORY',
  `filterValue` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  UNIQUE KEY `MarketplaceCategory_slug_key` (`slug`),
  KEY `MarketplaceCategory_categoryGroup_isActive_displayOrder_idx` (`categoryGroup`,`isActive`,`displayOrder`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
