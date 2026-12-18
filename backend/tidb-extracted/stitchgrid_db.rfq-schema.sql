/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `rfq` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyerOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `targetQuantity` int NOT NULL,
  `targetDate` datetime(3) DEFAULT NULL,
  `status` enum('DRAFT','OPEN','CLOSED','CANCELLED','AWARDED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OPEN',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `fabricSpec` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `garmentType` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `targetPrice` decimal(12,2) DEFAULT NULL,
  `submissionGroupId` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sampleImageUrl` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isPublic` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  KEY `Rfq_buyerOrgId_status_idx` (`buyerOrgId`,`status`),
  KEY `Rfq_submissionGroupId_idx` (`submissionGroupId`),
  CONSTRAINT `Rfq_buyerOrgId_fkey` FOREIGN KEY (`buyerOrgId`) REFERENCES `organization` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Rfq_submissionGroupId_fkey` FOREIGN KEY (`submissionGroupId`) REFERENCES `RfqSubmissionGroup` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
