/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `SupplierReelProduct` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reelId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catalogItemId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  UNIQUE KEY `SupplierReelProduct_reelId_catalogItemId_key` (`reelId`,`catalogItemId`),
  KEY `SupplierReelProduct_catalogItemId_idx` (`catalogItemId`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `SupplierReelProduct_reelId_fkey` FOREIGN KEY (`reelId`) REFERENCES `SupplierReel` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `SupplierReelProduct_catalogItemId_fkey` FOREIGN KEY (`catalogItemId`) REFERENCES `CatalogItem` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
