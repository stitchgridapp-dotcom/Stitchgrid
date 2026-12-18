/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `BuyerProductFavorite` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyerOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catalogItemId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  UNIQUE KEY `BuyerProductFavorite_buyerOrgId_catalogItemId_key` (`buyerOrgId`,`catalogItemId`),
  KEY `BuyerProductFavorite_buyerOrgId_createdAt_idx` (`buyerOrgId`,`createdAt`),
  KEY `BuyerProductFavorite_catalogItemId_idx` (`catalogItemId`),
  CONSTRAINT `BuyerProductFavorite_buyerOrgId_fkey` FOREIGN KEY (`buyerOrgId`) REFERENCES `Organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `BuyerProductFavorite_catalogItemId_fkey` FOREIGN KEY (`catalogItemId`) REFERENCES `CatalogItem` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
