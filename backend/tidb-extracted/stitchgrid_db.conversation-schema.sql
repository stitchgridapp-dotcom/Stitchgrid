/*!40014 SET FOREIGN_KEY_CHECKS=0*/;
/*!40101 SET NAMES binary*/;
CREATE TABLE `conversation` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyerOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplierOrgId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) /*T![clustered_index] CLUSTERED */,
  UNIQUE KEY `Conversation_buyerOrgId_supplierOrgId_key` (`buyerOrgId`,`supplierOrgId`),
  KEY `Conversation_buyerOrgId_createdAt_idx` (`buyerOrgId`,`createdAt`),
  KEY `Conversation_supplierOrgId_createdAt_idx` (`supplierOrgId`,`createdAt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
