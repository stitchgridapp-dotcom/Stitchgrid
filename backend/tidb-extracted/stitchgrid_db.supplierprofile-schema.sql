/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `supplierprofile` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `yearsInBusiness` int DEFAULT NULL,
  `productionCapacity` int DEFAULT NULL,
  `verificationStatus` enum('PENDING','APPROVED','REJECTED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `minimumOrderQuantity` int DEFAULT NULL,
  `sampleDevelopment` tinyint(1) NOT NULL DEFAULT '0',
  `fabricMinimumOrderQuantity` int DEFAULT NULL,
  `machineryEquipment` json DEFAULT NULL,
  `fabricManufacturingCapabilities` json DEFAULT NULL,
  `trimManufacturingCapabilities` json DEFAULT NULL,
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  UNIQUE KEY `SupplierProfile_organizationId_key` (`organizationId`),
  CONSTRAINT `SupplierProfile_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
