/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `SupplierBusinessCategory` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplierProfileId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  UNIQUE KEY `SupplierBusinessCategory_supplierProfileId_category_key` (`supplierProfileId`,`category`),
  KEY `SupplierBusinessCategory_category_idx` (`category`),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  CONSTRAINT `SupplierBusinessCategory_supplierProfileId_fkey` FOREIGN KEY (`supplierProfileId`) REFERENCES `SupplierProfile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
