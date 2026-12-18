/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `paymentmilestone` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paymentPlanId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sequence` int NOT NULL,
  `percentage` decimal(5,2) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `status` enum('UPCOMING','DUE','PAYMENT_PENDING','PAID','PROOF_SUBMITTED','APPROVED','REJECTED','RELEASE_PENDING','RELEASED','DISPUTED','REFUNDED','FAILED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UPCOMING',
  `dueDate` datetime(3) DEFAULT NULL,
  `proofUrl` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `completionNote` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `submittedAt` datetime(3) DEFAULT NULL,
  `approvedAt` datetime(3) DEFAULT NULL,
  `rejectedAt` datetime(3) DEFAULT NULL,
  `rejectionReason` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `releasedAt` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  UNIQUE KEY `PaymentMilestone_paymentPlanId_sequence_key` (`paymentPlanId`,`sequence`),
  KEY `PaymentMilestone_paymentPlanId_status_idx` (`paymentPlanId`,`status`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `PaymentMilestone_paymentPlanId_fkey` FOREIGN KEY (`paymentPlanId`) REFERENCES `paymentplan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
