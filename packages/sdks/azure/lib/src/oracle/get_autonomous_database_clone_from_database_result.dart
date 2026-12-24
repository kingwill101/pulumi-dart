// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_database_clone_from_database_long_term_backup_schedule.dart';

/// Result data returned by getAutonomousDatabaseCloneFromDatabase.
class const GetAutonomousDatabaseCloneFromDatabaseResult({
  /// The current amount of storage in use for user and system data, in terabytes (TB).
  final double? actualUsedDataStorageSizeInTb,

  /// The amount of storage currently allocated for the database tables and billed for, rounded up. When auto-scaling is not enabled, this value is equal to the `dataStorageSizeInTb` value. You can compare this value to the `actualUsedDataStorageSizeInTb` value to determine if a manual shrink operation is appropriate for your allocated storage.
  final double? allocatedStorageSizeInTb,

  /// A list of IP addresses on the access control list.
  final List<String>? allowedIpAddresses,

  /// Indicates if auto scaling is enabled for the Autonomous Database CPU core count.
  final bool? autoScalingEnabled,

  /// Indicates if auto scaling is enabled for the Autonomous Database storage.
  final bool? autoScalingForStorageEnabled,

  /// A list of Oracle Database versions available for a database upgrade. If there are no version upgrades available, this list is empty.
  final List<String>? availableUpgradeVersions,

  /// The backup retention period in days.
  final int? backupRetentionPeriodInDays,

  /// The character set for the autonomous database.
  final String? characterSet,

  /// The compute amount (CPUs) available to the database.
  final double? computeCount,

  /// The compute model of the Autonomous Database.
  final String? computeModel,

  /// The connection string used to connect to the Autonomous Database.
  final List<String>? connectionStrings,

  /// The number of CPU cores to be made available to the database. When the ECPU is selected, the value for cpuCoreCount is 0.
  final int? cpuCoreCount,

  /// A list of Customer's contact email addresses.
  final List<String>? customerContacts,

  /// The quantity of data in the database, in gigabytes.
  final int? dataStorageSizeInGb,

  /// The maximum storage that can be allocated for the database, in terabytes.
  final int? dataStorageSizeInTb,

  /// The Oracle Database version for Autonomous Database.
  final String? databaseVersion,

  /// The Autonomous Database workload type.
  final String? databaseWorkload,

  /// The display name for the Autonomous Database.
  final String? displayName,

  /// Indicates the number of seconds of data loss for a Data Guard failover.
  final int? failedDataRecoveryInSeconds,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The area assigned to In-Memory tables in Autonomous Database.
  final int? inMemoryAreaInGb,

  /// The Oracle license model that applied to the Oracle Autonomous Database.
  final String? licenseModel,

  /// Information about the current lifecycle state.
  final String? lifecycleDetails,

  /// The current state of the backup.
  final String? lifecycleState,

  /// Parameter that allows users to select an acceptable maximum data loss limit in seconds, up to which Automatic Failover will be triggered when necessary for a Local Autonomous Data Guard
  final int? localAdgAutoFailoverMaxDataLossLimitInSeconds,

  /// Indicates whether the Autonomous Database has local (in-region) Data Guard enabled. Not applicable to cross-region Autonomous Data Guard associations, or to Autonomous Databases using dedicated Exadata infrastructure or Exadata Cloud@Customer infrastructure.
  final bool? localDataGuardEnabled,

  /// The Azure Region where the autonomous database cloned from database exists.
  final String? location,

  /// A `longTermBackupSchedule` block as defined below.
  final List<GetAutonomousDatabaseCloneFromDatabaseLongTermBackupSchedule>?
  longTermBackupSchedules,

  /// The amount of memory in gigabytes per ECPU or OCPU.
  final int? memoryPerOracleComputeUnitInGb,

  /// Specifies if the Autonomous Database requires mTLS connections.
  final bool? mtlsConnectionRequired,
  final String? name,

  /// The national character set for the autonomous database.
  final String? nationalCharacterSet,
  final String? nextLongTermBackupTimestamp,

  /// The URL of the resource in the OCI console.
  final String? ociUrl,

  /// The [OCID](https://docs.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the autonomous database.
  final String? ocid,

  /// The list of [OCIDs](https://docs.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of standby databases located in Autonomous Data Guard remote regions that are associated with the source database. Note that for Autonomous Database Serverless instances, standby databases located in the same region as the source primary database do not have OCIDs.
  final List<String>? peerDatabaseIds,

  /// Indicates if the Autonomous Database version is a preview version.
  final bool? preview,

  /// Indicates if the Autonomous Database version is a preview version with service terms accepted.
  final bool? previewVersionWithServiceTermsAccepted,

  /// The private endpoint IP address for the resource.
  final String? privateEndpointIp,

  /// The private endpoint label for the resource.
  final String? privateEndpointLabel,

  /// The private endpoint for the resource.
  final String? privateEndpointUrl,

  /// An array of CPU values that an Autonomous Database can be scaled to.
  final List<int>? provisionableCpuses,

  /// Indicates whether reconnect clone is enabled.
  final bool? reconnectCloneEnabled,

  /// Indicates whether the clone is a refreshable clone.
  final bool? refreshableClone,

  /// The current refreshable status of the clone. Values include `Refreshing` and `NotRefreshing`.
  final String? refreshableStatus,

  /// Indicates whether the Autonomous Database has Cross Region Data Guard enabled. Not applicable to Autonomous Databases using dedicated Exadata infrastructure or Exadata Cloud@Customer infrastructure.
  final bool? remoteDataGuardEnabled,
  final String? resourceGroupName,

  /// The URL of the Service Console for the Autonomous Database.
  final String? serviceConsoleUrl,

  /// The ID of the source Autonomous Database from which this clone was created.
  final String? sourceAutonomousDatabaseId,

  /// The URL of the SQL web developer portal.
  final String? sqlWebDeveloperUrl,

  /// The ID to an Azure Resource Manager subnet the resource is associated with.
  final String? subnetId,

  /// The list of regions that support the creation of an Autonomous Database clone or an Autonomous Data Guard standby database.
  final List<String>? supportedRegionsToCloneTos,

  /// A mapping of tags assigned to the autonomous database clone from database.
  final Map<String, String>? tags,

  /// The timestamp the Autonomous Database was created.
  final String? timeCreatedInUtc,

  /// The timestamp the Autonomous Data Guard role was switched for the Autonomous Database. For databases that have standbys in both the primary Data Guard region and a remote Data Guard standby region, this is the latest timestamp of either the database using the "primary" role in the primary Data Guard region, or database located in the remote Data Guard standby region.
  final String? timeDataGuardRoleChangedInUtc,

  /// The timestamp the Always Free database will be automatically deleted because of inactivity. If the database is in the STOPPED state and without activity until this time, it will be deleted.
  final String? timeDeletionOfFreeAutonomousDatabaseInUtc,

  /// The timestamp that Autonomous Data Guard was enabled for an Autonomous Database where the standby was provisioned in the same region as the primary database.
  final String? timeLocalDataGuardEnabledInUtc,

  /// The timestamp when maintenance will begin.
  final String? timeMaintenanceBeginInUtc,

  /// The timestamp when maintenance will end.
  final String? timeMaintenanceEndInUtc,

  /// The timestamp of the last failover operation.
  final String? timeOfLastFailoverInUtc,

  /// The timestamp when the last refresh happened.
  final String? timeOfLastRefreshInUtc,

  /// The refresh point timestamp (UTC). The refresh point is the time to which the database was most recently refreshed. Data created after the refresh point is not included in the refresh.
  final String? timeOfLastRefreshPointInUtc,

  /// The timestamp of the last switchover operation for the Autonomous Database.
  final String? timeOfLastSwitchoverInUtc,

  /// The timestamp the Always Free database will be stopped because of inactivity. If this time is reached without any database activity, the database will automatically be put into the STOPPED state.
  final String? timeReclamationOfFreeAutonomousDatabaseInUtc,

  /// The time until reconnect clone is enabled.
  final String? timeUntilReconnectInUtc,

  /// The storage space consumed by Autonomous Database in gigabytes.
  final int? usedDataStorageSizeInGb,

  /// The amount of storage that has been used, in terabytes.
  final int? usedDataStorageSizeInTb,

  /// The ID to an Azure Resource Manager virtual network resource.
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualUsedDataStorageSizeInTb': ?actualUsedDataStorageSizeInTb,
      'allocatedStorageSizeInTb': ?allocatedStorageSizeInTb,
      'allowedIpAddresses': ?allowedIpAddresses,
      'autoScalingEnabled': ?autoScalingEnabled,
      'autoScalingForStorageEnabled': ?autoScalingForStorageEnabled,
      'availableUpgradeVersions': ?availableUpgradeVersions,
      'backupRetentionPeriodInDays': ?backupRetentionPeriodInDays,
      'characterSet': ?characterSet,
      'computeCount': ?computeCount,
      'computeModel': ?computeModel,
      'connectionStrings': ?connectionStrings,
      'cpuCoreCount': ?cpuCoreCount,
      'customerContacts': ?customerContacts,
      'dataStorageSizeInGb': ?dataStorageSizeInGb,
      'dataStorageSizeInTb': ?dataStorageSizeInTb,
      'databaseVersion': ?databaseVersion,
      'databaseWorkload': ?databaseWorkload,
      'displayName': ?displayName,
      'failedDataRecoveryInSeconds': ?failedDataRecoveryInSeconds,
      'id': ?id,
      'inMemoryAreaInGb': ?inMemoryAreaInGb,
      'licenseModel': ?licenseModel,
      'lifecycleDetails': ?lifecycleDetails,
      'lifecycleState': ?lifecycleState,
      'localAdgAutoFailoverMaxDataLossLimitInSeconds':
          ?localAdgAutoFailoverMaxDataLossLimitInSeconds,
      'localDataGuardEnabled': ?localDataGuardEnabled,
      'location': ?location,
      'longTermBackupSchedules': ?switch (longTermBackupSchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseCloneFromDatabaseLongTermBackupSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memoryPerOracleComputeUnitInGb': ?memoryPerOracleComputeUnitInGb,
      'mtlsConnectionRequired': ?mtlsConnectionRequired,
      'name': ?name,
      'nationalCharacterSet': ?nationalCharacterSet,
      'nextLongTermBackupTimestamp': ?nextLongTermBackupTimestamp,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'peerDatabaseIds': ?peerDatabaseIds,
      'preview': ?preview,
      'previewVersionWithServiceTermsAccepted':
          ?previewVersionWithServiceTermsAccepted,
      'privateEndpointIp': ?privateEndpointIp,
      'privateEndpointLabel': ?privateEndpointLabel,
      'privateEndpointUrl': ?privateEndpointUrl,
      'provisionableCpuses': ?provisionableCpuses,
      'reconnectCloneEnabled': ?reconnectCloneEnabled,
      'refreshableClone': ?refreshableClone,
      'refreshableStatus': ?refreshableStatus,
      'remoteDataGuardEnabled': ?remoteDataGuardEnabled,
      'resourceGroupName': ?resourceGroupName,
      'serviceConsoleUrl': ?serviceConsoleUrl,
      'sourceAutonomousDatabaseId': ?sourceAutonomousDatabaseId,
      'sqlWebDeveloperUrl': ?sqlWebDeveloperUrl,
      'subnetId': ?subnetId,
      'supportedRegionsToCloneTos': ?supportedRegionsToCloneTos,
      'tags': ?tags,
      'timeCreatedInUtc': ?timeCreatedInUtc,
      'timeDataGuardRoleChangedInUtc': ?timeDataGuardRoleChangedInUtc,
      'timeDeletionOfFreeAutonomousDatabaseInUtc':
          ?timeDeletionOfFreeAutonomousDatabaseInUtc,
      'timeLocalDataGuardEnabledInUtc': ?timeLocalDataGuardEnabledInUtc,
      'timeMaintenanceBeginInUtc': ?timeMaintenanceBeginInUtc,
      'timeMaintenanceEndInUtc': ?timeMaintenanceEndInUtc,
      'timeOfLastFailoverInUtc': ?timeOfLastFailoverInUtc,
      'timeOfLastRefreshInUtc': ?timeOfLastRefreshInUtc,
      'timeOfLastRefreshPointInUtc': ?timeOfLastRefreshPointInUtc,
      'timeOfLastSwitchoverInUtc': ?timeOfLastSwitchoverInUtc,
      'timeReclamationOfFreeAutonomousDatabaseInUtc':
          ?timeReclamationOfFreeAutonomousDatabaseInUtc,
      'timeUntilReconnectInUtc': ?timeUntilReconnectInUtc,
      'usedDataStorageSizeInGb': ?usedDataStorageSizeInGb,
      'usedDataStorageSizeInTb': ?usedDataStorageSizeInTb,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualUsedDataStorageSizeInTb: pulumi.decodeOptional(
        map['actualUsedDataStorageSizeInTb'],
        pulumi.decodeNumber,
      ),
      allocatedStorageSizeInTb: pulumi.decodeOptional(
        map['allocatedStorageSizeInTb'],
        pulumi.decodeNumber,
      ),
      allowedIpAddresses: pulumi.decodeOptional(
        map['allowedIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoScalingEnabled: pulumi.decodeOptional(
        map['autoScalingEnabled'],
        pulumi.decodeBool,
      ),
      autoScalingForStorageEnabled: pulumi.decodeOptional(
        map['autoScalingForStorageEnabled'],
        pulumi.decodeBool,
      ),
      availableUpgradeVersions: pulumi.decodeOptional(
        map['availableUpgradeVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupRetentionPeriodInDays: pulumi.decodeOptional(
        map['backupRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      characterSet: pulumi.decodeOptional(
        map['characterSet'],
        pulumi.decodeString,
      ),
      computeCount: pulumi.decodeOptional(
        map['computeCount'],
        pulumi.decodeNumber,
      ),
      computeModel: pulumi.decodeOptional(
        map['computeModel'],
        pulumi.decodeString,
      ),
      connectionStrings: pulumi.decodeOptional(
        map['connectionStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpuCoreCount: pulumi.decodeOptional(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      customerContacts: pulumi.decodeOptional(
        map['customerContacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataStorageSizeInGb: pulumi.decodeOptional(
        map['dataStorageSizeInGb'],
        pulumi.decodeInt,
      ),
      dataStorageSizeInTb: pulumi.decodeOptional(
        map['dataStorageSizeInTb'],
        pulumi.decodeInt,
      ),
      databaseVersion: pulumi.decodeOptional(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      databaseWorkload: pulumi.decodeOptional(
        map['databaseWorkload'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      failedDataRecoveryInSeconds: pulumi.decodeOptional(
        map['failedDataRecoveryInSeconds'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inMemoryAreaInGb: pulumi.decodeOptional(
        map['inMemoryAreaInGb'],
        pulumi.decodeInt,
      ),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      lifecycleDetails: pulumi.decodeOptional(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptional(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      localAdgAutoFailoverMaxDataLossLimitInSeconds: pulumi.decodeOptional(
        map['localAdgAutoFailoverMaxDataLossLimitInSeconds'],
        pulumi.decodeInt,
      ),
      localDataGuardEnabled: pulumi.decodeOptional(
        map['localDataGuardEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      longTermBackupSchedules: pulumi.decodeOptional(
        map['longTermBackupSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseCloneFromDatabaseLongTermBackupSchedule.fromMap,
        ),
      ),
      memoryPerOracleComputeUnitInGb: pulumi.decodeOptional(
        map['memoryPerOracleComputeUnitInGb'],
        pulumi.decodeInt,
      ),
      mtlsConnectionRequired: pulumi.decodeOptional(
        map['mtlsConnectionRequired'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nationalCharacterSet: pulumi.decodeOptional(
        map['nationalCharacterSet'],
        pulumi.decodeString,
      ),
      nextLongTermBackupTimestamp: pulumi.decodeOptional(
        map['nextLongTermBackupTimestamp'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptional(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      peerDatabaseIds: pulumi.decodeOptional(
        map['peerDatabaseIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preview: pulumi.decodeOptional(map['preview'], pulumi.decodeBool),
      previewVersionWithServiceTermsAccepted: pulumi.decodeOptional(
        map['previewVersionWithServiceTermsAccepted'],
        pulumi.decodeBool,
      ),
      privateEndpointIp: pulumi.decodeOptional(
        map['privateEndpointIp'],
        pulumi.decodeString,
      ),
      privateEndpointLabel: pulumi.decodeOptional(
        map['privateEndpointLabel'],
        pulumi.decodeString,
      ),
      privateEndpointUrl: pulumi.decodeOptional(
        map['privateEndpointUrl'],
        pulumi.decodeString,
      ),
      provisionableCpuses: pulumi.decodeOptional(
        map['provisionableCpuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      reconnectCloneEnabled: pulumi.decodeOptional(
        map['reconnectCloneEnabled'],
        pulumi.decodeBool,
      ),
      refreshableClone: pulumi.decodeOptional(
        map['refreshableClone'],
        pulumi.decodeBool,
      ),
      refreshableStatus: pulumi.decodeOptional(
        map['refreshableStatus'],
        pulumi.decodeString,
      ),
      remoteDataGuardEnabled: pulumi.decodeOptional(
        map['remoteDataGuardEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceConsoleUrl: pulumi.decodeOptional(
        map['serviceConsoleUrl'],
        pulumi.decodeString,
      ),
      sourceAutonomousDatabaseId: pulumi.decodeOptional(
        map['sourceAutonomousDatabaseId'],
        pulumi.decodeString,
      ),
      sqlWebDeveloperUrl: pulumi.decodeOptional(
        map['sqlWebDeveloperUrl'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      supportedRegionsToCloneTos: pulumi.decodeOptional(
        map['supportedRegionsToCloneTos'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeCreatedInUtc: pulumi.decodeOptional(
        map['timeCreatedInUtc'],
        pulumi.decodeString,
      ),
      timeDataGuardRoleChangedInUtc: pulumi.decodeOptional(
        map['timeDataGuardRoleChangedInUtc'],
        pulumi.decodeString,
      ),
      timeDeletionOfFreeAutonomousDatabaseInUtc: pulumi.decodeOptional(
        map['timeDeletionOfFreeAutonomousDatabaseInUtc'],
        pulumi.decodeString,
      ),
      timeLocalDataGuardEnabledInUtc: pulumi.decodeOptional(
        map['timeLocalDataGuardEnabledInUtc'],
        pulumi.decodeString,
      ),
      timeMaintenanceBeginInUtc: pulumi.decodeOptional(
        map['timeMaintenanceBeginInUtc'],
        pulumi.decodeString,
      ),
      timeMaintenanceEndInUtc: pulumi.decodeOptional(
        map['timeMaintenanceEndInUtc'],
        pulumi.decodeString,
      ),
      timeOfLastFailoverInUtc: pulumi.decodeOptional(
        map['timeOfLastFailoverInUtc'],
        pulumi.decodeString,
      ),
      timeOfLastRefreshInUtc: pulumi.decodeOptional(
        map['timeOfLastRefreshInUtc'],
        pulumi.decodeString,
      ),
      timeOfLastRefreshPointInUtc: pulumi.decodeOptional(
        map['timeOfLastRefreshPointInUtc'],
        pulumi.decodeString,
      ),
      timeOfLastSwitchoverInUtc: pulumi.decodeOptional(
        map['timeOfLastSwitchoverInUtc'],
        pulumi.decodeString,
      ),
      timeReclamationOfFreeAutonomousDatabaseInUtc: pulumi.decodeOptional(
        map['timeReclamationOfFreeAutonomousDatabaseInUtc'],
        pulumi.decodeString,
      ),
      timeUntilReconnectInUtc: pulumi.decodeOptional(
        map['timeUntilReconnectInUtc'],
        pulumi.decodeString,
      ),
      usedDataStorageSizeInGb: pulumi.decodeOptional(
        map['usedDataStorageSizeInGb'],
        pulumi.decodeInt,
      ),
      usedDataStorageSizeInTb: pulumi.decodeOptional(
        map['usedDataStorageSizeInTb'],
        pulumi.decodeInt,
      ),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
