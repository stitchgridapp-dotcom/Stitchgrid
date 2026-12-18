/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `SupplierReelEvent` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `eventKey` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reelId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `viewerKey` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `eventType` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `watchSeconds` int NOT NULL DEFAULT '0',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  UNIQUE KEY `SupplierReelEvent_eventKey_key` (`eventKey`),
  KEY `SupplierReelEvent_viewerKey_eventType_createdAt_idx` (`viewerKey`,`eventType`,`createdAt`),
  KEY `SupplierReelEvent_reelId_eventType_createdAt_idx` (`reelId`,`eventType`,`createdAt`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `SupplierReelEvent_reelId_fkey` FOREIGN KEY (`reelId`) REFERENCES `SupplierReel` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
