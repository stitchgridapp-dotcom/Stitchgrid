/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `QualityCheckReport` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purchaseOrderId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplierUserId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('SUBMITTED','APPROVED','RECHECK_REQUESTED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SUBMITTED',
  `totalQuantity` int NOT NULL,
  `inspectedQuantity` int NOT NULL,
  `passedQuantity` int NOT NULL,
  `defectiveQuantity` int NOT NULL,
  `checklist` json NOT NULL,
  `photos` json NOT NULL,
  `defectivePhotos` json DEFAULT NULL,
  `remarks` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyerFeedback` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reviewedByUserId` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `submittedAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `reviewedAt` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  KEY `QualityCheckReport_purchaseOrderId_status_submittedAt_idx` (`purchaseOrderId`,`status`,`submittedAt`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `QualityCheckReport_purchaseOrderId_fkey` FOREIGN KEY (`purchaseOrderId`) REFERENCES `PurchaseOrder` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
