/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `SupplierCapability` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplierProfileId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `capabilityGroup` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  UNIQUE KEY `SupplierCapability_supplierProfileId_capabilityGroup_value_key` (`supplierProfileId`,`capabilityGroup`,`value`),
  KEY `SupplierCapability_supplierProfileId_capabilityGroup_idx` (`supplierProfileId`,`capabilityGroup`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `SupplierCapability_supplierProfileId_fkey` FOREIGN KEY (`supplierProfileId`) REFERENCES `SupplierProfile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
