/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `CatalogItemReview` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catalogItemId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyerOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` int NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photoUrls` json DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  UNIQUE KEY `CatalogItemReview_catalogItemId_buyerOrgId_key` (`catalogItemId`,`buyerOrgId`),
  KEY `CatalogItemReview_catalogItemId_createdAt_idx` (`catalogItemId`,`createdAt`),
  KEY `CatalogItemReview_buyerOrgId_createdAt_idx` (`buyerOrgId`,`createdAt`),
  CONSTRAINT `CatalogItemReview_catalogItemId_fkey` FOREIGN KEY (`catalogItemId`) REFERENCES `CatalogItem` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `CatalogItemReview_buyerOrgId_fkey` FOREIGN KEY (`buyerOrgId`) REFERENCES `Organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
