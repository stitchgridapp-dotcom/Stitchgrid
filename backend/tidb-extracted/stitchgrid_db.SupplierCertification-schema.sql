/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `SupplierCertification` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplierProfileId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `issuer` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `certificateNumber` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `documentUrl` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issuedAt` datetime(3) DEFAULT NULL,
  `expiresAt` datetime(3) DEFAULT NULL,
  `status` enum('PENDING','VERIFIED','REJECTED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `reviewNote` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  KEY `SupplierCertification_supplierProfileId_status_createdAt_idx` (`supplierProfileId`,`status`,`createdAt`),
  KEY `SupplierCertification_status_createdAt_idx` (`status`,`createdAt`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `SupplierCertification_supplierProfileId_fkey` FOREIGN KEY (`supplierProfileId`) REFERENCES `SupplierProfile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
