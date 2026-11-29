-- phpMyAdmin SQL Dump
-- version 4.9.11
-- https://www.phpmyadmin.net/
--
-- Generation Time: Nov 29, 2026 at 10:07 PM
-- Server version: 10.11.19-MariaDB-log
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
--
CREATE DATABASE IF NOT EXISTS `DATABASE_NAME` DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci;
USE `DATABASE_NAME`;

-- --------------------------------------------------------

--
-- Table structure for table `a_new_keywords`
--

CREATE TABLE `a_new_keywords` (
  `old_keywords` varchar(300) DEFAULT NULL,
  `new_keyword` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `g2_AccessMap`
--

CREATE TABLE `g2_AccessMap` (
  `g_accessListId` int(11) NOT NULL,
  `g_userOrGroupId` int(11) NOT NULL,
  `g_permission` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_AccessSubscriberMap`
--

CREATE TABLE `g2_AccessSubscriberMap` (
  `g_itemId` int(11) NOT NULL,
  `g_accessListId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_AlbumItem`
--

CREATE TABLE `g2_AlbumItem` (
  `g_id` int(11) NOT NULL,
  `g_theme` varchar(32) DEFAULT NULL,
  `g_orderBy` varchar(128) DEFAULT NULL,
  `g_orderDirection` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_AnimationItem`
--

CREATE TABLE `g2_AnimationItem` (
  `g_id` int(11) NOT NULL,
  `g_width` int(11) DEFAULT NULL,
  `g_height` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_CacheMap`
--

CREATE TABLE `g2_CacheMap` (
  `g_key` varchar(32) NOT NULL,
  `g_value` longtext DEFAULT NULL,
  `g_userId` int(11) NOT NULL,
  `g_itemId` int(11) NOT NULL,
  `g_type` varchar(32) NOT NULL,
  `g_timestamp` int(11) NOT NULL,
  `g_isEmpty` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_ChildEntity`
--

CREATE TABLE `g2_ChildEntity` (
  `g_id` int(11) NOT NULL,
  `g_parentId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_Comment`
--

CREATE TABLE `g2_Comment` (
  `g_id` int(11) NOT NULL,
  `g_commenterId` int(11) NOT NULL,
  `g_host` varchar(128) NOT NULL,
  `g_subject` varchar(128) DEFAULT NULL,
  `g_comment` text DEFAULT NULL,
  `g_date` int(11) NOT NULL,
  `g_author` varchar(128) DEFAULT NULL,
  `g_publishStatus` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_DataItem`
--

CREATE TABLE `g2_DataItem` (
  `g_id` int(11) NOT NULL,
  `g_mimeType` varchar(128) DEFAULT NULL,
  `g_size` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_Derivative`
--

CREATE TABLE `g2_Derivative` (
  `g_id` int(11) NOT NULL,
  `g_derivativeSourceId` int(11) NOT NULL,
  `g_derivativeOperations` varchar(255) DEFAULT NULL,
  `g_derivativeOrder` int(11) NOT NULL,
  `g_derivativeSize` int(11) DEFAULT NULL,
  `g_derivativeType` int(11) NOT NULL,
  `g_mimeType` varchar(128) NOT NULL,
  `g_postFilterOperations` varchar(255) DEFAULT NULL,
  `g_isBroken` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_DerivativeImage`
--

CREATE TABLE `g2_DerivativeImage` (
  `g_id` int(11) NOT NULL,
  `g_width` int(11) DEFAULT NULL,
  `g_height` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_DerivativePrefsMap`
--

CREATE TABLE `g2_DerivativePrefsMap` (
  `g_itemId` int(11) DEFAULT NULL,
  `g_order` int(11) DEFAULT NULL,
  `g_derivativeType` int(11) DEFAULT NULL,
  `g_derivativeOperations` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_DescendentCountsMap`
--

CREATE TABLE `g2_DescendentCountsMap` (
  `g_userId` int(11) NOT NULL,
  `g_itemId` int(11) NOT NULL,
  `g_descendentCount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_Entity`
--

CREATE TABLE `g2_Entity` (
  `g_id` int(11) NOT NULL,
  `g_creationTimestamp` int(11) NOT NULL,
  `g_isLinkable` int(1) NOT NULL,
  `g_linkId` int(11) DEFAULT NULL,
  `g_modificationTimestamp` int(11) NOT NULL,
  `g_serialNumber` int(11) NOT NULL,
  `g_entityType` varchar(32) NOT NULL,
  `g_onLoadHandlers` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_EventLogMap`
--

CREATE TABLE `g2_EventLogMap` (
  `g_id` int(11) NOT NULL,
  `g_userId` int(11) DEFAULT NULL,
  `g_type` varchar(32) DEFAULT NULL,
  `g_summary` varchar(255) DEFAULT NULL,
  `g_details` text DEFAULT NULL,
  `g_location` varchar(255) DEFAULT NULL,
  `g_client` varchar(128) DEFAULT NULL,
  `g_timestamp` int(11) NOT NULL,
  `g_referer` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_ExifPropertiesMap`
--

CREATE TABLE `g2_ExifPropertiesMap` (
  `g_property` varchar(128) DEFAULT NULL,
  `g_viewMode` int(11) DEFAULT NULL,
  `g_sequence` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_ExternalIdMap`
--

CREATE TABLE `g2_ExternalIdMap` (
  `g_externalId` varchar(128) NOT NULL,
  `g_entityType` varchar(32) NOT NULL,
  `g_entityId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_FactoryMap`
--

CREATE TABLE `g2_FactoryMap` (
  `g_classType` varchar(128) DEFAULT NULL,
  `g_className` varchar(128) DEFAULT NULL,
  `g_implId` varchar(128) DEFAULT NULL,
  `g_implPath` varchar(128) DEFAULT NULL,
  `g_implModuleId` varchar(128) DEFAULT NULL,
  `g_hints` varchar(255) DEFAULT NULL,
  `g_orderWeight` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_FailedLoginsMap`
--

CREATE TABLE `g2_FailedLoginsMap` (
  `g_userName` varchar(32) NOT NULL,
  `g_count` int(11) NOT NULL,
  `g_lastAttempt` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_FileSystemEntity`
--

CREATE TABLE `g2_FileSystemEntity` (
  `g_id` int(11) NOT NULL,
  `g_pathComponent` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_Group`
--

CREATE TABLE `g2_Group` (
  `g_id` int(11) NOT NULL,
  `g_groupType` int(11) NOT NULL,
  `g_groupName` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_Item`
--

CREATE TABLE `g2_Item` (
  `g_id` int(11) NOT NULL,
  `g_canContainChildren` int(1) NOT NULL,
  `g_description` text DEFAULT NULL,
  `g_keywords` varchar(255) DEFAULT NULL,
  `g_ownerId` int(11) NOT NULL,
  `g_renderer` varchar(128) DEFAULT NULL,
  `g_summary` varchar(255) DEFAULT NULL,
  `g_title` varchar(128) DEFAULT NULL,
  `g_viewedSinceTimestamp` int(11) NOT NULL,
  `g_originationTimestamp` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_ItemAttributesMap`
--

CREATE TABLE `g2_ItemAttributesMap` (
  `g_itemId` int(11) NOT NULL,
  `g_viewCount` int(11) DEFAULT NULL,
  `g_orderWeight` int(11) DEFAULT NULL,
  `g_parentSequence` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_Lock`
--

CREATE TABLE `g2_Lock` (
  `g_lockId` int(11) DEFAULT NULL,
  `g_readEntityId` int(11) DEFAULT NULL,
  `g_writeEntityId` int(11) DEFAULT NULL,
  `g_freshUntil` int(11) DEFAULT NULL,
  `g_request` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_MaintenanceMap`
--

CREATE TABLE `g2_MaintenanceMap` (
  `g_runId` int(11) NOT NULL,
  `g_taskId` varchar(128) NOT NULL,
  `g_timestamp` int(11) DEFAULT NULL,
  `g_success` int(1) DEFAULT NULL,
  `g_details` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_mapv3Map`
--

CREATE TABLE `g2_mapv3Map` (
  `g_itemId` varchar(11) NOT NULL,
  `g_field` varchar(128) NOT NULL,
  `g_value` varchar(255) DEFAULT NULL,
  `g_setId` int(11) DEFAULT NULL,
  `g_setType` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_MimeTypeMap`
--

CREATE TABLE `g2_MimeTypeMap` (
  `g_extension` varchar(32) NOT NULL,
  `g_mimeType` varchar(128) NOT NULL,
  `g_viewable` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_MovieItem`
--

CREATE TABLE `g2_MovieItem` (
  `g_id` int(11) NOT NULL,
  `g_width` int(11) DEFAULT NULL,
  `g_height` int(11) DEFAULT NULL,
  `g_duration` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_PermissionSetMap`
--

CREATE TABLE `g2_PermissionSetMap` (
  `g_module` varchar(128) NOT NULL,
  `g_permission` varchar(128) NOT NULL,
  `g_description` varchar(255) DEFAULT NULL,
  `g_bits` int(11) NOT NULL,
  `g_flags` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_PhotoItem`
--

CREATE TABLE `g2_PhotoItem` (
  `g_id` int(11) NOT NULL,
  `g_width` int(11) DEFAULT NULL,
  `g_height` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_PluginMap`
--

CREATE TABLE `g2_PluginMap` (
  `g_pluginType` varchar(32) NOT NULL,
  `g_pluginId` varchar(32) NOT NULL,
  `g_active` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_PluginPackageMap`
--

CREATE TABLE `g2_PluginPackageMap` (
  `g_pluginType` varchar(32) NOT NULL,
  `g_pluginId` varchar(32) NOT NULL,
  `g_packageName` varchar(32) NOT NULL,
  `g_packageVersion` varchar(32) NOT NULL,
  `g_packageBuild` varchar(32) NOT NULL,
  `g_locked` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_PluginParameterMap`
--

CREATE TABLE `g2_PluginParameterMap` (
  `g_pluginType` varchar(32) NOT NULL,
  `g_pluginId` varchar(32) NOT NULL,
  `g_itemId` int(11) NOT NULL,
  `g_parameterName` varchar(128) NOT NULL,
  `g_parameterValue` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_RecoverPasswordMap`
--

CREATE TABLE `g2_RecoverPasswordMap` (
  `g_userName` varchar(32) NOT NULL,
  `g_authString` varchar(32) NOT NULL,
  `g_requestExpires` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_Schema`
--

CREATE TABLE `g2_Schema` (
  `g_name` varchar(128) NOT NULL,
  `g_major` int(11) NOT NULL,
  `g_minor` int(11) NOT NULL,
  `g_createSql` text DEFAULT NULL,
  `g_pluginId` varchar(32) DEFAULT NULL,
  `g_type` varchar(32) DEFAULT NULL,
  `g_info` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_SequenceEventLog`
--

CREATE TABLE `g2_SequenceEventLog` (
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `g2_SequenceId`
--

CREATE TABLE `g2_SequenceId` (
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_german2_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `g2_SequenceLock`
--

CREATE TABLE `g2_SequenceLock` (
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_german2_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `g2_SessionMap`
--

CREATE TABLE `g2_SessionMap` (
  `g_id` varchar(32) NOT NULL,
  `g_userId` int(11) NOT NULL,
  `g_remoteIdentifier` varchar(128) NOT NULL,
  `g_creationTimestamp` int(11) NOT NULL,
  `g_modificationTimestamp` int(11) NOT NULL,
  `g_data` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_ThumbnailImage`
--

CREATE TABLE `g2_ThumbnailImage` (
  `g_id` int(11) NOT NULL,
  `g_mimeType` varchar(128) DEFAULT NULL,
  `g_size` int(11) DEFAULT NULL,
  `g_width` int(11) DEFAULT NULL,
  `g_height` int(11) DEFAULT NULL,
  `g_itemMimeTypes` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_TkOperatnMap`
--

CREATE TABLE `g2_TkOperatnMap` (
  `g_name` varchar(128) NOT NULL,
  `g_parametersCrc` varchar(32) NOT NULL,
  `g_outputMimeType` varchar(128) DEFAULT NULL,
  `g_description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_TkOperatnMimeTypeMap`
--

CREATE TABLE `g2_TkOperatnMimeTypeMap` (
  `g_operationName` varchar(128) NOT NULL,
  `g_toolkitId` varchar(128) NOT NULL,
  `g_mimeType` varchar(128) NOT NULL,
  `g_priority` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_TkOperatnParameterMap`
--

CREATE TABLE `g2_TkOperatnParameterMap` (
  `g_operationName` varchar(128) NOT NULL,
  `g_position` int(11) NOT NULL,
  `g_type` varchar(128) NOT NULL,
  `g_description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_TkPropertyMap`
--

CREATE TABLE `g2_TkPropertyMap` (
  `g_name` varchar(128) NOT NULL,
  `g_type` varchar(128) NOT NULL,
  `g_description` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_TkPropertyMimeTypeMap`
--

CREATE TABLE `g2_TkPropertyMimeTypeMap` (
  `g_propertyName` varchar(128) NOT NULL,
  `g_toolkitId` varchar(128) NOT NULL,
  `g_mimeType` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_UnknownItem`
--

CREATE TABLE `g2_UnknownItem` (
  `g_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_User`
--

CREATE TABLE `g2_User` (
  `g_id` int(11) NOT NULL,
  `g_userName` varchar(32) NOT NULL,
  `g_fullName` varchar(128) DEFAULT NULL,
  `g_hashedPassword` varchar(128) DEFAULT NULL,
  `g_email` varchar(255) DEFAULT NULL,
  `g_language` varchar(128) DEFAULT NULL,
  `g_locked` int(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_UserGroupMap`
--

CREATE TABLE `g2_UserGroupMap` (
  `g_userId` int(11) NOT NULL,
  `g_groupId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `g2_WatermarkImage`
--

CREATE TABLE `g2_WatermarkImage` (
  `g_id` int(11) NOT NULL,
  `g_applyToPreferred` int(1) DEFAULT NULL,
  `g_applyToResizes` int(1) DEFAULT NULL,
  `g_applyToThumbnail` int(1) DEFAULT NULL,
  `g_name` varchar(128) NOT NULL,
  `g_fileName` varchar(128) NOT NULL,
  `g_mimeType` varchar(128) DEFAULT NULL,
  `g_size` int(11) DEFAULT NULL,
  `g_width` int(11) DEFAULT NULL,
  `g_height` int(11) DEFAULT NULL,
  `g_ownerId` int(11) DEFAULT NULL,
  `g_xPercentage` varchar(32) DEFAULT NULL,
  `g_yPercentage` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `g2_AccessMap`
--
ALTER TABLE `g2_AccessMap`
  ADD PRIMARY KEY (`g_accessListId`,`g_userOrGroupId`),
  ADD KEY `g2_AccessMap_83732` (`g_accessListId`),
  ADD KEY `g2_AccessMap_48775` (`g_userOrGroupId`),
  ADD KEY `g2_AccessMap_18058` (`g_permission`);

--
-- Indexes for table `g2_AccessSubscriberMap`
--
ALTER TABLE `g2_AccessSubscriberMap`
  ADD PRIMARY KEY (`g_itemId`),
  ADD KEY `g2_AccessSubscriberMap_83732` (`g_accessListId`);

--
-- Indexes for table `g2_AlbumItem`
--
ALTER TABLE `g2_AlbumItem`
  ADD PRIMARY KEY (`g_id`);

--
-- Indexes for table `g2_AnimationItem`
--
ALTER TABLE `g2_AnimationItem`
  ADD PRIMARY KEY (`g_id`);

--
-- Indexes for table `g2_CacheMap`
--
ALTER TABLE `g2_CacheMap`
  ADD PRIMARY KEY (`g_key`,`g_userId`,`g_itemId`,`g_type`),
  ADD KEY `g2_CacheMap_75985` (`g_itemId`),
  ADD KEY `g2_CacheMap_21979` (`g_userId`,`g_timestamp`,`g_isEmpty`);

--
-- Indexes for table `g2_ChildEntity`
--
ALTER TABLE `g2_ChildEntity`
  ADD PRIMARY KEY (`g_id`),
  ADD KEY `g2_ChildEntity_52718` (`g_parentId`);

--
-- Indexes for table `g2_Comment`
--
ALTER TABLE `g2_Comment`
  ADD PRIMARY KEY (`g_id`),
  ADD KEY `g2_Comment_95610` (`g_date`),
  ADD KEY `g2_Comment_70722` (`g_publishStatus`);

--
-- Indexes for table `g2_DataItem`
--
ALTER TABLE `g2_DataItem`
  ADD PRIMARY KEY (`g_id`);

--
-- Indexes for table `g2_Derivative`
--
ALTER TABLE `g2_Derivative`
  ADD PRIMARY KEY (`g_id`),
  ADD KEY `g2_Derivative_85338` (`g_derivativeSourceId`),
  ADD KEY `g2_Derivative_25243` (`g_derivativeOrder`),
  ADD KEY `g2_Derivative_97216` (`g_derivativeType`);

--
-- Indexes for table `g2_DerivativeImage`
--
ALTER TABLE `g2_DerivativeImage`
  ADD PRIMARY KEY (`g_id`);

--
-- Indexes for table `g2_DerivativePrefsMap`
--
ALTER TABLE `g2_DerivativePrefsMap`
  ADD KEY `g2_DerivativePrefsMap_75985` (`g_itemId`);

--
-- Indexes for table `g2_DescendentCountsMap`
--
ALTER TABLE `g2_DescendentCountsMap`
  ADD PRIMARY KEY (`g_userId`,`g_itemId`);

--
-- Indexes for table `g2_Entity`
--
ALTER TABLE `g2_Entity`
  ADD PRIMARY KEY (`g_id`),
  ADD KEY `g2_Entity_76255` (`g_creationTimestamp`),
  ADD KEY `g2_Entity_35978` (`g_isLinkable`),
  ADD KEY `g2_Entity_44738` (`g_linkId`),
  ADD KEY `g2_Entity_63025` (`g_modificationTimestamp`),
  ADD KEY `g2_Entity_60702` (`g_serialNumber`);

--
-- Indexes for table `g2_EventLogMap`
--
ALTER TABLE `g2_EventLogMap`
  ADD PRIMARY KEY (`g_id`),
  ADD KEY `g2_EventLogMap_24286` (`g_timestamp`);

--
-- Indexes for table `g2_ExifPropertiesMap`
--
ALTER TABLE `g2_ExifPropertiesMap`
  ADD UNIQUE KEY `g_property` (`g_property`,`g_viewMode`);

--
-- Indexes for table `g2_ExternalIdMap`
--
ALTER TABLE `g2_ExternalIdMap`
  ADD PRIMARY KEY (`g_externalId`,`g_entityType`);

--
-- Indexes for table `g2_FailedLoginsMap`
--
ALTER TABLE `g2_FailedLoginsMap`
  ADD PRIMARY KEY (`g_userName`);

--
-- Indexes for table `g2_FileSystemEntity`
--
ALTER TABLE `g2_FileSystemEntity`
  ADD PRIMARY KEY (`g_id`),
  ADD KEY `g2_FileSystemEntity_3406` (`g_pathComponent`);

--
-- Indexes for table `g2_Group`
--
ALTER TABLE `g2_Group`
  ADD PRIMARY KEY (`g_id`),
  ADD UNIQUE KEY `g_groupName` (`g_groupName`);

--
-- Indexes for table `g2_Item`
--
ALTER TABLE `g2_Item`
  ADD PRIMARY KEY (`g_id`),
  ADD KEY `g2_Item_99070` (`g_keywords`),
  ADD KEY `g2_Item_21573` (`g_ownerId`),
  ADD KEY `g2_Item_54147` (`g_summary`),
  ADD KEY `g2_Item_90059` (`g_title`);

--
-- Indexes for table `g2_ItemAttributesMap`
--
ALTER TABLE `g2_ItemAttributesMap`
  ADD PRIMARY KEY (`g_itemId`),
  ADD KEY `g2_ItemAttributesMap_95270` (`g_parentSequence`);

--
-- Indexes for table `g2_Lock`
--
ALTER TABLE `g2_Lock`
  ADD KEY `g2_Lock_11039` (`g_lockId`);

--
-- Indexes for table `g2_MaintenanceMap`
--
ALTER TABLE `g2_MaintenanceMap`
  ADD PRIMARY KEY (`g_runId`),
  ADD KEY `g2_MaintenanceMap_21687` (`g_taskId`);

--
-- Indexes for table `g2_mapv3Map`
--
ALTER TABLE `g2_mapv3Map`
  ADD KEY `g2_mapv3Map_75985` (`g_itemId`);

--
-- Indexes for table `g2_MimeTypeMap`
--
ALTER TABLE `g2_MimeTypeMap`
  ADD PRIMARY KEY (`g_extension`);

--
-- Indexes for table `g2_MovieItem`
--
ALTER TABLE `g2_MovieItem`
  ADD PRIMARY KEY (`g_id`);

--
-- Indexes for table `g2_PermissionSetMap`
--
ALTER TABLE `g2_PermissionSetMap`
  ADD UNIQUE KEY `g_permission` (`g_permission`);

--
-- Indexes for table `g2_PhotoItem`
--
ALTER TABLE `g2_PhotoItem`
  ADD PRIMARY KEY (`g_id`);

--
-- Indexes for table `g2_PluginMap`
--
ALTER TABLE `g2_PluginMap`
  ADD PRIMARY KEY (`g_pluginType`,`g_pluginId`);

--
-- Indexes for table `g2_PluginPackageMap`
--
ALTER TABLE `g2_PluginPackageMap`
  ADD KEY `g2_PluginPackageMap_80596` (`g_pluginType`);

--
-- Indexes for table `g2_PluginParameterMap`
--
ALTER TABLE `g2_PluginParameterMap`
  ADD UNIQUE KEY `g_pluginType` (`g_pluginType`,`g_pluginId`,`g_itemId`,`g_parameterName`),
  ADD KEY `g2_PluginParameterMap_80596` (`g_pluginType`),
  ADD KEY `g2_PluginParameterMap_12808` (`g_pluginType`,`g_pluginId`,`g_itemId`);

--
-- Indexes for table `g2_RecoverPasswordMap`
--
ALTER TABLE `g2_RecoverPasswordMap`
  ADD PRIMARY KEY (`g_userName`);

--
-- Indexes for table `g2_Schema`
--
ALTER TABLE `g2_Schema`
  ADD PRIMARY KEY (`g_name`);

--
-- Indexes for table `g2_SessionMap`
--
ALTER TABLE `g2_SessionMap`
  ADD PRIMARY KEY (`g_id`),
  ADD KEY `g2_SessionMap_53500` (`g_userId`,`g_creationTimestamp`,`g_modificationTimestamp`);

--
-- Indexes for table `g2_ThumbnailImage`
--
ALTER TABLE `g2_ThumbnailImage`
  ADD PRIMARY KEY (`g_id`);

--
-- Indexes for table `g2_TkOperatnMap`
--
ALTER TABLE `g2_TkOperatnMap`
  ADD PRIMARY KEY (`g_name`);

--
-- Indexes for table `g2_TkOperatnMimeTypeMap`
--
ALTER TABLE `g2_TkOperatnMimeTypeMap`
  ADD KEY `g2_TkOperatnMimeTypeMap_2014` (`g_operationName`),
  ADD KEY `g2_TkOperatnMimeTypeMap_79463` (`g_mimeType`);

--
-- Indexes for table `g2_TkOperatnParameterMap`
--
ALTER TABLE `g2_TkOperatnParameterMap`
  ADD KEY `g2_TkOperatnParameterMap_2014` (`g_operationName`);

--
-- Indexes for table `g2_TkPropertyMimeTypeMap`
--
ALTER TABLE `g2_TkPropertyMimeTypeMap`
  ADD KEY `g2_TkPropertyMimeTypeMap_52881` (`g_propertyName`),
  ADD KEY `g2_TkPropertyMimeTypeMap_79463` (`g_mimeType`);

--
-- Indexes for table `g2_UnknownItem`
--
ALTER TABLE `g2_UnknownItem`
  ADD PRIMARY KEY (`g_id`);

--
-- Indexes for table `g2_User`
--
ALTER TABLE `g2_User`
  ADD PRIMARY KEY (`g_id`),
  ADD UNIQUE KEY `g_userName` (`g_userName`);

--
-- Indexes for table `g2_UserGroupMap`
--
ALTER TABLE `g2_UserGroupMap`
  ADD KEY `g2_UserGroupMap_69068` (`g_userId`),
  ADD KEY `g2_UserGroupMap_89328` (`g_groupId`);

--
-- Indexes for table `g2_WatermarkImage`
--
ALTER TABLE `g2_WatermarkImage`
  ADD PRIMARY KEY (`g_id`),
  ADD UNIQUE KEY `g_fileName` (`g_fileName`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
