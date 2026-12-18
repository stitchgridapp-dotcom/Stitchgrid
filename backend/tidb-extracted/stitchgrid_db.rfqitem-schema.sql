/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `rfqitem` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rfqId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int NOT NULL,
  `unit` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pieces',
  `catalogItemId` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specifications` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  KEY `RfqItem_rfqId_fkey` (`rfqId`),
  KEY `RfqItem_catalogItemId_idx` (`catalogItemId`),
  CONSTRAINT `RfqItem_rfqId_fkey` FOREIGN KEY (`rfqId`) REFERENCES `rfq` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `RfqItem_catalogItemId_fkey` FOREIGN KEY (`catalogItemId`) REFERENCES `CatalogItem` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
