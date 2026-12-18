/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `CatalogItemImage` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catalogItemId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `imageUrl` varchar(2000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sortOrder` int NOT NULL DEFAULT '0',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  KEY `CatalogItemImage_catalogItemId_sortOrder_idx` (`catalogItemId`,`sortOrder`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `CatalogItemImage_catalogItemId_fkey` FOREIGN KEY (`catalogItemId`) REFERENCES `CatalogItem` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
