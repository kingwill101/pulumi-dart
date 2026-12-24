// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_database_admin_password_source.dart';
import 'get_autonomous_database_customer_contacts_to_send_to_oci.dart';
import 'get_autonomous_database_db_tools_detail.dart';
import 'get_autonomous_database_long_term_backup_schedule.dart';
import 'get_autonomous_database_resource_pool_summary.dart';
import 'get_autonomous_database_scheduled_operation.dart';

/// Result data returned by getAutonomousDatabase.
class const GetAutonomousDatabaseResult({
  /// Actual data storage currently in use, in TB.
  final double? actualUsedDataStorageSizeInTbs,

  /// Source of the ADMIN password. See `adminPasswordSource` Block below.
  final List<GetAutonomousDatabaseAdminPasswordSource>? adminPasswordSources,

  /// Storage currently allocated, in TB.
  final double? allocatedStorageSizeInTbs,

  /// IP addresses allowed to access the database.
  final List<String>? allowlistedIps,

  /// ARN of the Autonomous Database.
  final String? arn,

  /// Automatic refresh frequency in seconds.
  final int? autoRefreshFrequencyInSeconds,

  /// Refresh lag from the source in seconds.
  final int? autoRefreshPointLagInSeconds,

  /// Maintenance schedule type.
  final String? autonomousMaintenanceScheduleType,

  /// Availability Zone of the database.
  final String? availabilityZone,

  /// Availability Zone ID of the database.
  final String? availabilityZoneId,

  /// Oracle Database versions available for upgrade.
  final List<String>? availableUpgradeVersions,

  /// Automatic backup retention period in days.
  final int? backupRetentionPeriodInDays,

  /// Maximum BYOL compute capacity.
  final double? byolComputeCountLimit,

  /// Database character set.
  final String? characterSet,

  /// Compute capacity allocated to the database tool.
  final double? computeCount,

  /// Compute model, either `ECPU` or `OCPU`.
  final String? computeModel,

  /// Allocated CPU core count.
  final int? cpuCoreCount,

  /// Creation date and time.
  final String? createdAt,

  /// Customer contacts that receive operational notifications from OCI.
  final List<GetAutonomousDatabaseCustomerContactsToSendToOci>?
  customerContactsToSendToOcis,

  /// Data volume size in GB.
  final int? dataStorageSizeInGbs,

  /// Data volume size in TB.
  final double? dataStorageSizeInTbs,

  /// Oracle Database edition.
  final String? databaseEdition,

  /// Autonomous Database type.
  final String? databaseType,

  /// Database name.
  final String? dbName,

  /// Database management tools enabled for the database.
  final List<GetAutonomousDatabaseDbToolsDetail>? dbToolsDetails,

  /// Oracle Database software version.
  final String? dbVersion,

  /// Database workload.
  final String? dbWorkload,

  /// User-friendly database name.
  final String? displayName,

  /// Encryption key provider.
  final String? encryptionKeyProvider,
  final String? id,

  /// Whether automatic compute scaling is enabled.
  final bool? isAutoScalingEnabled,

  /// Whether automatic storage scaling is enabled.
  final bool? isAutoScalingForStorageEnabled,

  /// Whether the backup retention period is locked.
  final bool? isBackupRetentionLocked,

  /// Whether local Oracle Data Guard is enabled.
  final bool? isLocalDataGuardEnabled,

  /// Whether mutual TLS is required.
  final bool? isMtlsConnectionRequired,

  /// Whether the database is a refreshable clone.
  final bool? isRefreshableClone,

  /// ARN of the AWS KMS encryption key, when configured.
  final String? kmsKeyId,

  /// Oracle license model.
  final String? licenseModel,

  /// Maximum automatic-failover data-loss limit in seconds.
  final int? localAdgAutoFailoverMaxDataLossLimit,

  /// Long-term backup schedule.
  final List<GetAutonomousDatabaseLongTermBackupSchedule>?
  longTermBackupSchedules,

  /// National character set.
  final String? ncharacterSet,

  /// OCI resource anchor name.
  final String? ociResourceAnchorName,

  /// OCI console URL.
  final String? ociUrl,

  /// Oracle Cloud Identifier.
  final String? ocid,

  /// ARN of the associated ODB network.
  final String? odbNetworkArn,

  /// ID of the associated ODB network.
  final String? odbNetworkId,

  /// Database open mode.
  final String? openMode,

  /// Progress of the current operation.
  final double? percentProgress,

  /// Database permission level.
  final String? permissionLevel,

  /// Private endpoint hostname.
  final String? privateEndpoint,

  /// Private endpoint IP address.
  final String? privateEndpointIp,

  /// Private endpoint label.
  final String? privateEndpointLabel,

  /// Refresh mode of a refreshable clone.
  final String? refreshableMode,
  final String? region,

  /// Resource-pool leader database ID.
  final String? resourcePoolLeaderId,

  /// Resource pool configuration.
  final List<GetAutonomousDatabaseResourcePoolSummary>? resourcePoolSummaries,

  /// Scheduled database start and stop times.
  final List<GetAutonomousDatabaseScheduledOperation>? scheduledOperations,

  /// Oracle service console URL.
  final String? serviceConsoleUrl,

  /// ID of the source database or backup.
  final String? sourceId,

  /// Oracle SQL Developer Web URL.
  final String? sqlWebDeveloperUrl,

  /// IP addresses allowed to access the standby database.
  final List<String>? standbyAllowlistedIps,

  /// Source of standby allowlisted IPs.
  final String? standbyAllowlistedIpsSource,

  /// Current database lifecycle status.
  final String? status,

  /// Additional lifecycle status information.
  final String? statusReason,

  /// Map of tags assigned to the Autonomous Database.
  final Map<String, String>? tags,

  /// Automatic refresh start date and time.
  final String? timeOfAutoRefreshStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualUsedDataStorageSizeInTbs': ?actualUsedDataStorageSizeInTbs,
      'adminPasswordSources': ?switch (adminPasswordSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseAdminPasswordSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'allocatedStorageSizeInTbs': ?allocatedStorageSizeInTbs,
      'allowlistedIps': ?allowlistedIps,
      'arn': ?arn,
      'autoRefreshFrequencyInSeconds': ?autoRefreshFrequencyInSeconds,
      'autoRefreshPointLagInSeconds': ?autoRefreshPointLagInSeconds,
      'autonomousMaintenanceScheduleType': ?autonomousMaintenanceScheduleType,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'availableUpgradeVersions': ?availableUpgradeVersions,
      'backupRetentionPeriodInDays': ?backupRetentionPeriodInDays,
      'byolComputeCountLimit': ?byolComputeCountLimit,
      'characterSet': ?characterSet,
      'computeCount': ?computeCount,
      'computeModel': ?computeModel,
      'cpuCoreCount': ?cpuCoreCount,
      'createdAt': ?createdAt,
      'customerContactsToSendToOcis': ?switch (customerContactsToSendToOcis) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseCustomerContactsToSendToOci,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataStorageSizeInGbs': ?dataStorageSizeInGbs,
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'databaseEdition': ?databaseEdition,
      'databaseType': ?databaseType,
      'dbName': ?dbName,
      'dbToolsDetails': ?switch (dbToolsDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseDbToolsDetail,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dbVersion': ?dbVersion,
      'dbWorkload': ?dbWorkload,
      'displayName': ?displayName,
      'encryptionKeyProvider': ?encryptionKeyProvider,
      'id': ?id,
      'isAutoScalingEnabled': ?isAutoScalingEnabled,
      'isAutoScalingForStorageEnabled': ?isAutoScalingForStorageEnabled,
      'isBackupRetentionLocked': ?isBackupRetentionLocked,
      'isLocalDataGuardEnabled': ?isLocalDataGuardEnabled,
      'isMtlsConnectionRequired': ?isMtlsConnectionRequired,
      'isRefreshableClone': ?isRefreshableClone,
      'kmsKeyId': ?kmsKeyId,
      'licenseModel': ?licenseModel,
      'localAdgAutoFailoverMaxDataLossLimit':
          ?localAdgAutoFailoverMaxDataLossLimit,
      'longTermBackupSchedules': ?switch (longTermBackupSchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseLongTermBackupSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ncharacterSet': ?ncharacterSet,
      'ociResourceAnchorName': ?ociResourceAnchorName,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'odbNetworkArn': ?odbNetworkArn,
      'odbNetworkId': ?odbNetworkId,
      'openMode': ?openMode,
      'percentProgress': ?percentProgress,
      'permissionLevel': ?permissionLevel,
      'privateEndpoint': ?privateEndpoint,
      'privateEndpointIp': ?privateEndpointIp,
      'privateEndpointLabel': ?privateEndpointLabel,
      'refreshableMode': ?refreshableMode,
      'region': ?region,
      'resourcePoolLeaderId': ?resourcePoolLeaderId,
      'resourcePoolSummaries': ?switch (resourcePoolSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseResourcePoolSummary,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scheduledOperations': ?switch (scheduledOperations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseScheduledOperation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceConsoleUrl': ?serviceConsoleUrl,
      'sourceId': ?sourceId,
      'sqlWebDeveloperUrl': ?sqlWebDeveloperUrl,
      'standbyAllowlistedIps': ?standbyAllowlistedIps,
      'standbyAllowlistedIpsSource': ?standbyAllowlistedIpsSource,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'timeOfAutoRefreshStart': ?timeOfAutoRefreshStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualUsedDataStorageSizeInTbs: pulumi.decodeOptional(
        map['actualUsedDataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      adminPasswordSources: pulumi.decodeOptional(
        map['adminPasswordSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseAdminPasswordSource.fromMap,
        ),
      ),
      allocatedStorageSizeInTbs: pulumi.decodeOptional(
        map['allocatedStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      allowlistedIps: pulumi.decodeOptional(
        map['allowlistedIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      autoRefreshFrequencyInSeconds: pulumi.decodeOptional(
        map['autoRefreshFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      autoRefreshPointLagInSeconds: pulumi.decodeOptional(
        map['autoRefreshPointLagInSeconds'],
        pulumi.decodeInt,
      ),
      autonomousMaintenanceScheduleType: pulumi.decodeOptional(
        map['autonomousMaintenanceScheduleType'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availableUpgradeVersions: pulumi.decodeOptional(
        map['availableUpgradeVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupRetentionPeriodInDays: pulumi.decodeOptional(
        map['backupRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      byolComputeCountLimit: pulumi.decodeOptional(
        map['byolComputeCountLimit'],
        pulumi.decodeNumber,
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
      cpuCoreCount: pulumi.decodeOptional(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      customerContactsToSendToOcis: pulumi.decodeOptional(
        map['customerContactsToSendToOcis'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseCustomerContactsToSendToOci.fromMap,
        ),
      ),
      dataStorageSizeInGbs: pulumi.decodeOptional(
        map['dataStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dataStorageSizeInTbs: pulumi.decodeOptional(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      databaseEdition: pulumi.decodeOptional(
        map['databaseEdition'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeOptional(
        map['databaseType'],
        pulumi.decodeString,
      ),
      dbName: pulumi.decodeOptional(map['dbName'], pulumi.decodeString),
      dbToolsDetails: pulumi.decodeOptional(
        map['dbToolsDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseDbToolsDetail.fromMap,
        ),
      ),
      dbVersion: pulumi.decodeOptional(map['dbVersion'], pulumi.decodeString),
      dbWorkload: pulumi.decodeOptional(map['dbWorkload'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionKeyProvider: pulumi.decodeOptional(
        map['encryptionKeyProvider'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isAutoScalingEnabled: pulumi.decodeOptional(
        map['isAutoScalingEnabled'],
        pulumi.decodeBool,
      ),
      isAutoScalingForStorageEnabled: pulumi.decodeOptional(
        map['isAutoScalingForStorageEnabled'],
        pulumi.decodeBool,
      ),
      isBackupRetentionLocked: pulumi.decodeOptional(
        map['isBackupRetentionLocked'],
        pulumi.decodeBool,
      ),
      isLocalDataGuardEnabled: pulumi.decodeOptional(
        map['isLocalDataGuardEnabled'],
        pulumi.decodeBool,
      ),
      isMtlsConnectionRequired: pulumi.decodeOptional(
        map['isMtlsConnectionRequired'],
        pulumi.decodeBool,
      ),
      isRefreshableClone: pulumi.decodeOptional(
        map['isRefreshableClone'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      localAdgAutoFailoverMaxDataLossLimit: pulumi.decodeOptional(
        map['localAdgAutoFailoverMaxDataLossLimit'],
        pulumi.decodeInt,
      ),
      longTermBackupSchedules: pulumi.decodeOptional(
        map['longTermBackupSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseLongTermBackupSchedule.fromMap,
        ),
      ),
      ncharacterSet: pulumi.decodeOptional(
        map['ncharacterSet'],
        pulumi.decodeString,
      ),
      ociResourceAnchorName: pulumi.decodeOptional(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptional(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      odbNetworkArn: pulumi.decodeOptional(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      odbNetworkId: pulumi.decodeOptional(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
      openMode: pulumi.decodeOptional(map['openMode'], pulumi.decodeString),
      percentProgress: pulumi.decodeOptional(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      permissionLevel: pulumi.decodeOptional(
        map['permissionLevel'],
        pulumi.decodeString,
      ),
      privateEndpoint: pulumi.decodeOptional(
        map['privateEndpoint'],
        pulumi.decodeString,
      ),
      privateEndpointIp: pulumi.decodeOptional(
        map['privateEndpointIp'],
        pulumi.decodeString,
      ),
      privateEndpointLabel: pulumi.decodeOptional(
        map['privateEndpointLabel'],
        pulumi.decodeString,
      ),
      refreshableMode: pulumi.decodeOptional(
        map['refreshableMode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourcePoolLeaderId: pulumi.decodeOptional(
        map['resourcePoolLeaderId'],
        pulumi.decodeString,
      ),
      resourcePoolSummaries: pulumi.decodeOptional(
        map['resourcePoolSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseResourcePoolSummary.fromMap,
        ),
      ),
      scheduledOperations: pulumi.decodeOptional(
        map['scheduledOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseScheduledOperation.fromMap,
        ),
      ),
      serviceConsoleUrl: pulumi.decodeOptional(
        map['serviceConsoleUrl'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeOptional(map['sourceId'], pulumi.decodeString),
      sqlWebDeveloperUrl: pulumi.decodeOptional(
        map['sqlWebDeveloperUrl'],
        pulumi.decodeString,
      ),
      standbyAllowlistedIps: pulumi.decodeOptional(
        map['standbyAllowlistedIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      standbyAllowlistedIpsSource: pulumi.decodeOptional(
        map['standbyAllowlistedIpsSource'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeOfAutoRefreshStart: pulumi.decodeOptional(
        map['timeOfAutoRefreshStart'],
        pulumi.decodeString,
      ),
    );
  }
}
