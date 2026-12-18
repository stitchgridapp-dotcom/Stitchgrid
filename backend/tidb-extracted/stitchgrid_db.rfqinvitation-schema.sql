/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `rfqinvitation` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rfqId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplierOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('INVITED','VIEWED','RESPONDED','DECLINED','EXPIRED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INVITED',
  `invitedAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  UNIQUE KEY `RfqInvitation_rfqId_supplierOrgId_key` (`rfqId`,`supplierOrgId`),
  KEY `RfqInvitation_supplierOrgId_status_idx` (`supplierOrgId`,`status`),
  CONSTRAINT `RfqInvitation_rfqId_fkey` FOREIGN KEY (`rfqId`) REFERENCES `rfq` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
