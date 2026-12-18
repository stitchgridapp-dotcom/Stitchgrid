/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `CartItem` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyerOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catalogItemId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `variantSelections` json DEFAULT NULL,
  UNIQUE KEY `CartItem_buyerOrgId_catalogItemId_key` (`buyerOrgId`,`catalogItemId`),
  KEY `CartItem_buyerOrgId_updatedAt_idx` (`buyerOrgId`,`updatedAt`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  KEY `CartItem_catalogItemId_fkey` (`catalogItemId`),
  CONSTRAINT `CartItem_buyerOrgId_fkey` FOREIGN KEY (`buyerOrgId`) REFERENCES `Organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `CartItem_catalogItemId_fkey` FOREIGN KEY (`catalogItemId`) REFERENCES `CatalogItem` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
