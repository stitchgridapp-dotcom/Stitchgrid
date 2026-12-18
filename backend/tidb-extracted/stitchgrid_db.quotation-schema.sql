/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `quotation` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rfqId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplierOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyerOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `totalAmount` decimal(12,2) NOT NULL,
  `currency` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INR',
  `leadTimeDays` int NOT NULL,
  `validityUntil` datetime(3) DEFAULT NULL,
  `terms` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('DRAFT','SUBMITTED','REVISED','ACCEPTED','REJECTED','WITHDRAWN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SUBMITTED',
  `revision` int NOT NULL DEFAULT '1',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `moq` int DEFAULT NULL,
  `sampleCost` decimal(12,2) DEFAULT NULL,
  `sampleLeadDays` int DEFAULT NULL,
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  KEY `Quotation_rfqId_supplierOrgId_idx` (`rfqId`,`supplierOrgId`),
  KEY `Quotation_buyerOrgId_status_idx` (`buyerOrgId`,`status`),
  KEY `Quotation_supplierOrgId_fkey` (`supplierOrgId`),
  CONSTRAINT `Quotation_rfqId_fkey` FOREIGN KEY (`rfqId`) REFERENCES `rfq` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Quotation_supplierOrgId_fkey` FOREIGN KEY (`supplierOrgId`) REFERENCES `organization` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
