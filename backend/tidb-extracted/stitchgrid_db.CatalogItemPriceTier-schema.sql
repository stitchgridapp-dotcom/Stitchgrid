/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `CatalogItemPriceTier` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catalogItemId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `minQuantity` int NOT NULL,
  `maxQuantity` int DEFAULT NULL,
  `unitPrice` decimal(12,2) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  KEY `CatalogItemPriceTier_catalogItemId_minQuantity_idx` (`catalogItemId`,`minQuantity`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `CatalogItemPriceTier_catalogItemId_fkey` FOREIGN KEY (`catalogItemId`) REFERENCES `CatalogItem` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
