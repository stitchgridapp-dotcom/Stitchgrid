/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `suppliercategory` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplierProfileId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `imageUrl` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  UNIQUE KEY `SupplierCategory_supplierProfileId_category_key` (`supplierProfileId`,`category`),
  CONSTRAINT `SupplierCategory_supplierProfileId_fkey` FOREIGN KEY (`supplierProfileId`) REFERENCES `supplierprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
