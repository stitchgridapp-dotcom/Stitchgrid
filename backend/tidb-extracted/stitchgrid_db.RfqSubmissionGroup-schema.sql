/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `RfqSubmissionGroup` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyerOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deliveryLocation` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `targetDate` datetime(3) DEFAULT NULL,
  `targetPrice` decimal(12,2) DEFAULT NULL,
  `instructions` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  KEY `RfqSubmissionGroup_buyerOrgId_createdAt_idx` (`buyerOrgId`,`createdAt`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `RfqSubmissionGroup_buyerOrgId_fkey` FOREIGN KEY (`buyerOrgId`) REFERENCES `Organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
