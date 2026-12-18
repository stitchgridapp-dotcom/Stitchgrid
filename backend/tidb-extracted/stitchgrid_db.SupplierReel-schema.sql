/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `SupplierReel` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `videoUrl` varchar(2000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `durationSeconds` int NOT NULL,
  `status` enum('PENDING','APPROVED','REJECTED','HIDDEN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `isActive` tinyint(1) NOT NULL DEFAULT '0',
  `moderationNote` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `impressionCount` int NOT NULL DEFAULT '0',
  `viewCount` int NOT NULL DEFAULT '0',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  KEY `SupplierReel_status_isActive_createdAt_idx` (`status`,`isActive`,`createdAt`),
  KEY `SupplierReel_organizationId_createdAt_idx` (`organizationId`,`createdAt`),
  KEY `SupplierReel_impressionCount_status_isActive_idx` (`impressionCount`,`status`,`isActive`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `SupplierReel_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
