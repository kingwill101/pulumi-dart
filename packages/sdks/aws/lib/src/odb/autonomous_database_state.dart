// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autonomous_database_admin_password_source.dart';
import 'autonomous_database_customer_contacts_to_send_to_oci.dart';
import 'autonomous_database_db_tools_detail.dart';
import 'autonomous_database_long_term_backup_schedule.dart';
import 'autonomous_database_resource_pool_summary.dart';
import 'autonomous_database_scheduled_operation.dart';
import 'autonomous_database_source_configuration.dart';
import 'autonomous_database_timeouts.dart';
import 'autonomous_database_transportable_tablespace.dart';

/// Input properties used for looking up and filtering AutonomousDatabase resources.
class const AutonomousDatabaseState({
  /// Actual data storage currently in use, in TB.
  final pulumi.Input<double?>? actualUsedDataStorageSizeInTbs,

  /// Sensitive password for the `ADMIN` user. Must be between 12 and 30 characters. This value is stored in Terraform state. Conflicts with `adminPasswordSource` and `adminPasswordWo`.
  final pulumi.Input<String?>? adminPassword,

  /// Source of the `ADMIN` password. Conflicts with `adminPassword` and `adminPasswordWo`. See `adminPasswordSource` Block below.
  final pulumi.Input<AutonomousDatabaseAdminPasswordSource?>?
  adminPasswordSource,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Sensitive write-only password for the `ADMIN` user. Must be between 12 and 30 characters. The value is sent to AWS but is never stored in pulumi preview or state. Requires Terraform 1.11 or later. Set `adminPasswordWoVersion` with this argument. Conflicts with `adminPassword` and `adminPasswordSource`.
  final pulumi.Input<String?>? adminPasswordWo,

  /// Arbitrary integer stored in state. Change this value together with `adminPasswordWo` to rotate the ADMIN password.
  final pulumi.Input<int?>? adminPasswordWoVersion,

  /// Storage currently allocated, in TB.
  final pulumi.Input<double?>? allocatedStorageSizeInTbs,

  /// List of between 1 and 1024 IP addresses allowed to access the database.
  final pulumi.Input<List<String>?>? allowlistedIps,

  /// ARN of the Autonomous Database.
  final pulumi.Input<String?>? arn,

  /// Automatic refresh frequency, in seconds, for a refreshable clone.
  final pulumi.Input<int?>? autoRefreshFrequencyInSeconds,

  /// Refresh lag, in seconds, between a refreshable clone and its source.
  final pulumi.Input<int?>? autoRefreshPointLagInSeconds,

  /// Maintenance schedule type. Valid values are `EARLY` and `REGULAR`.
  final pulumi.Input<String?>? autonomousMaintenanceScheduleType,

  /// Availability Zone of the database.
  final pulumi.Input<String?>? availabilityZone,

  /// Availability Zone ID of the database.
  final pulumi.Input<String?>? availabilityZoneId,

  /// Oracle Database versions available for upgrade.
  final pulumi.Input<List<String>?>? availableUpgradeVersions,

  /// Automatic backup retention period, in days.
  final pulumi.Input<int?>? backupRetentionPeriodInDays,

  /// Maximum compute capacity under the bring-your-own-license model. Minimum value is `2`.
  final pulumi.Input<double?>? byolComputeCountLimit,

  /// Database character set. Changing this value creates a new resource.
  final pulumi.Input<String?>? characterSet,

  /// Compute capacity in ECPUs or OCPUs. Valid values are from `0.1` through `512`.
  final pulumi.Input<double?>? computeCount,

  /// Compute model, either `ECPU` or `OCPU`.
  final pulumi.Input<String?>? computeModel,

  /// Allocated CPU core count. Valid values are from `1` through `128`.
  final pulumi.Input<int?>? cpuCoreCount,

  /// Creation date and time.
  final pulumi.Input<String?>? createdAt,

  /// Customer contacts that receive operational notifications from OCI. See `customerContactsToSendToOci` Block below.
  final pulumi.Input<List<AutonomousDatabaseCustomerContactsToSendToOci>?>?
  customerContactsToSendToOcis,

  /// Data volume size in GB. Valid values are from `20` through `393216`.
  final pulumi.Input<int?>? dataStorageSizeInGbs,

  /// Data volume size in TB. Configured values must be whole numbers from `1` through `384`. When this argument is omitted, AWS can return a fractional value, for example when storage is configured in GB.
  final pulumi.Input<double?>? dataStorageSizeInTbs,

  /// Oracle Database edition. Valid values are `STANDARD_EDITION` and `ENTERPRISE_EDITION`.
  final pulumi.Input<String?>? databaseEdition,

  /// Autonomous Database type.
  final pulumi.Input<String?>? databaseType,

  /// Database name. Must begin with a letter, contain only alphanumeric characters, and contain at most 30 characters.
  final pulumi.Input<String?>? dbName,

  /// Database management tools to enable. See `dbToolsDetails` Block below.
  final pulumi.Input<List<AutonomousDatabaseDbToolsDetail>?>? dbToolsDetails,

  /// Oracle Database software version.
  final pulumi.Input<String?>? dbVersion,

  /// Database workload. Valid values are `OLTP`, `AJD`, `APEX`, and `LH`.
  final pulumi.Input<String?>? dbWorkload,

  /// User-friendly database name.
  final pulumi.Input<String?>? displayName,

  /// Encryption key provider. Valid configurable values are `ORACLE_MANAGED` and `AWS_KMS`.
  final pulumi.Input<String?>? encryptionKeyProvider,

  /// Whether automatic compute scaling is enabled.
  final pulumi.Input<bool?>? isAutoScalingEnabled,

  /// Whether automatic storage scaling is enabled.
  final pulumi.Input<bool?>? isAutoScalingForStorageEnabled,

  /// Whether the backup retention period is locked against shortening.
  final pulumi.Input<bool?>? isBackupRetentionLocked,

  /// Whether local Oracle Data Guard is enabled.
  final pulumi.Input<bool?>? isLocalDataGuardEnabled,

  /// Whether mutual TLS is required for database connections.
  final pulumi.Input<bool?>? isMtlsConnectionRequired,

  /// Whether the database is a refreshable clone.
  final pulumi.Input<bool?>? isRefreshableClone,

  /// ARN of the AWS KMS key used when `encryptionKeyProvider` is `AWS_KMS`.
  final pulumi.Input<String?>? kmsKeyId,

  /// Oracle license model. Valid values are `BRING_YOUR_OWN_LICENSE` and `LICENSE_INCLUDED`.
  final pulumi.Input<String?>? licenseModel,

  /// Maximum data-loss limit, in seconds, for automatic local Data Guard failover.
  final pulumi.Input<int?>? localAdgAutoFailoverMaxDataLossLimit,

  /// Long-term backup schedule. See `longTermBackupSchedule` Block below.
  final pulumi.Input<AutonomousDatabaseLongTermBackupSchedule?>?
  longTermBackupSchedule,

  /// National character set. Changing this value creates a new resource.
  final pulumi.Input<String?>? ncharacterSet,

  /// OCI resource anchor name.
  final pulumi.Input<String?>? ociResourceAnchorName,

  /// OCI console URL.
  final pulumi.Input<String?>? ociUrl,

  /// Oracle Cloud Identifier.
  final pulumi.Input<String?>? ocid,

  /// ARN of the associated ODB network.
  final pulumi.Input<String?>? odbNetworkArn,

  /// ID of the ODB network used by the database. Changing this value creates a new resource.
  final pulumi.Input<String?>? odbNetworkId,

  /// Database open mode.
  final pulumi.Input<String?>? openMode,

  /// Progress of the current operation.
  final pulumi.Input<double?>? percentProgress,

  /// Database permission level.
  final pulumi.Input<String?>? permissionLevel,

  /// Private endpoint hostname.
  final pulumi.Input<String?>? privateEndpoint,

  /// Private endpoint IP address.
  final pulumi.Input<String?>? privateEndpointIp,

  /// Private endpoint label.
  final pulumi.Input<String?>? privateEndpointLabel,

  /// Refresh mode for a refreshable clone.
  final pulumi.Input<String?>? refreshableMode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the resource-pool leader Autonomous Database.
  final pulumi.Input<String?>? resourcePoolLeaderId,

  /// Resource pool configuration. See `resourcePoolSummary` Block below.
  final pulumi.Input<AutonomousDatabaseResourcePoolSummary?>?
  resourcePoolSummary,

  /// Scheduled database start and stop times. See `scheduledOperations` Block below.
  final pulumi.Input<List<AutonomousDatabaseScheduledOperation>?>?
  scheduledOperations,

  /// Oracle service console URL.
  final pulumi.Input<String?>? serviceConsoleUrl,

  /// Source from which to create the database. Valid values are `NONE`, `DATABASE`, `BACKUP_FROM_ID`, `BACKUP_FROM_TIMESTAMP`, `CROSS_REGION_DATAGUARD`, `CROSS_REGION_DISASTER_RECOVERY`, and `CLONE_TO_REFRESHABLE`. Changing this value creates a new resource.
  final pulumi.Input<String?>? source,

  /// Source-specific configuration used during creation. See `sourceConfiguration` Block below. Changing this value creates a new resource.
  final pulumi.Input<AutonomousDatabaseSourceConfiguration?>?
  sourceConfiguration,

  /// ID of the source database or backup.
  final pulumi.Input<String?>? sourceId,

  /// Oracle SQL Developer Web URL.
  final pulumi.Input<String?>? sqlWebDeveloperUrl,

  /// List of between 1 and 1024 IP addresses allowed to access the standby database.
  final pulumi.Input<List<String>?>? standbyAllowlistedIps,

  /// Source of the standby allowlist. Valid values are `PRIMARY`, `SEPARATE`, and `NOT_APPLICABLE`.
  final pulumi.Input<String?>? standbyAllowlistedIpsSource,

  /// Current database lifecycle status.
  final pulumi.Input<String?>? status,

  /// Additional lifecycle status information.
  final pulumi.Input<String?>? statusReason,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// RFC3339 timestamp at which automatic refresh begins.
  final pulumi.Input<String?>? timeOfAutoRefreshStart,
  final pulumi.Input<AutonomousDatabaseTimeouts?>? timeouts,

  /// Transportable tablespace configuration. See `transportableTablespace` Block below. Changing this value creates a new resource.
  final pulumi.Input<AutonomousDatabaseTransportableTablespace?>?
  transportableTablespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualUsedDataStorageSizeInTbs': ?actualUsedDataStorageSizeInTbs,
      'adminPassword': ?adminPassword,
      'adminPasswordSource':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseAdminPasswordSource,
            Map<String, dynamic>
          >(adminPasswordSource, (value) => value.toMap()),
      'adminPasswordWo': ?adminPasswordWo,
      'adminPasswordWoVersion': ?adminPasswordWoVersion,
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
      'customerContactsToSendToOcis':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutonomousDatabaseCustomerContactsToSendToOci>,
            List<Map<String, dynamic>>
          >(
            customerContactsToSendToOcis,
            (value) =>
                pulumi.Input.encodeList<
                  AutonomousDatabaseCustomerContactsToSendToOci,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataStorageSizeInGbs': ?dataStorageSizeInGbs,
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'databaseEdition': ?databaseEdition,
      'databaseType': ?databaseType,
      'dbName': ?dbName,
      'dbToolsDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutonomousDatabaseDbToolsDetail>,
            List<Map<String, dynamic>>
          >(
            dbToolsDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AutonomousDatabaseDbToolsDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbVersion': ?dbVersion,
      'dbWorkload': ?dbWorkload,
      'displayName': ?displayName,
      'encryptionKeyProvider': ?encryptionKeyProvider,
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
      'longTermBackupSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseLongTermBackupSchedule,
            Map<String, dynamic>
          >(longTermBackupSchedule, (value) => value.toMap()),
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
      'resourcePoolSummary':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseResourcePoolSummary,
            Map<String, dynamic>
          >(resourcePoolSummary, (value) => value.toMap()),
      'scheduledOperations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutonomousDatabaseScheduledOperation>,
            List<Map<String, dynamic>>
          >(
            scheduledOperations,
            (value) =>
                pulumi.Input.encodeList<
                  AutonomousDatabaseScheduledOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceConsoleUrl': ?serviceConsoleUrl,
      'source': ?source,
      'sourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseSourceConfiguration,
            Map<String, dynamic>
          >(sourceConfiguration, (value) => value.toMap()),
      'sourceId': ?sourceId,
      'sqlWebDeveloperUrl': ?sqlWebDeveloperUrl,
      'standbyAllowlistedIps': ?standbyAllowlistedIps,
      'standbyAllowlistedIpsSource': ?standbyAllowlistedIpsSource,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeOfAutoRefreshStart': ?timeOfAutoRefreshStart,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transportableTablespace':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseTransportableTablespace,
            Map<String, dynamic>
          >(transportableTablespace, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualUsedDataStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['actualUsedDataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminPasswordSource: pulumi.decodeOptionalObjectInput(
        map['adminPasswordSource'],
        AutonomousDatabaseAdminPasswordSource.fromMap,
      ),
      adminPasswordWo: pulumi.decodeOptionalInput(
        map['adminPasswordWo'],
        pulumi.decodeString,
      ),
      adminPasswordWoVersion: pulumi.decodeOptionalInput(
        map['adminPasswordWoVersion'],
        pulumi.decodeInt,
      ),
      allocatedStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['allocatedStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      allowlistedIps: pulumi.decodeOptionalInput(
        map['allowlistedIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoRefreshFrequencyInSeconds: pulumi.decodeOptionalInput(
        map['autoRefreshFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      autoRefreshPointLagInSeconds: pulumi.decodeOptionalInput(
        map['autoRefreshPointLagInSeconds'],
        pulumi.decodeInt,
      ),
      autonomousMaintenanceScheduleType: pulumi.decodeOptionalInput(
        map['autonomousMaintenanceScheduleType'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availableUpgradeVersions: pulumi.decodeOptionalInput(
        map['availableUpgradeVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupRetentionPeriodInDays: pulumi.decodeOptionalInput(
        map['backupRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      byolComputeCountLimit: pulumi.decodeOptionalInput(
        map['byolComputeCountLimit'],
        pulumi.decodeNumber,
      ),
      characterSet: pulumi.decodeOptionalInput(
        map['characterSet'],
        pulumi.decodeString,
      ),
      computeCount: pulumi.decodeOptionalInput(
        map['computeCount'],
        pulumi.decodeNumber,
      ),
      computeModel: pulumi.decodeOptionalInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeOptionalInput(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      customerContactsToSendToOcis: pulumi.decodeOptionalInput(
        map['customerContactsToSendToOcis'],
        (value) => pulumi.decodeObjectList(
          value,
          AutonomousDatabaseCustomerContactsToSendToOci.fromMap,
        ),
      ),
      dataStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['dataStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dataStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      databaseEdition: pulumi.decodeOptionalInput(
        map['databaseEdition'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
      dbToolsDetails: pulumi.decodeOptionalInput(
        map['dbToolsDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          AutonomousDatabaseDbToolsDetail.fromMap,
        ),
      ),
      dbVersion: pulumi.decodeOptionalInput(
        map['dbVersion'],
        pulumi.decodeString,
      ),
      dbWorkload: pulumi.decodeOptionalInput(
        map['dbWorkload'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionKeyProvider: pulumi.decodeOptionalInput(
        map['encryptionKeyProvider'],
        pulumi.decodeString,
      ),
      isAutoScalingEnabled: pulumi.decodeOptionalInput(
        map['isAutoScalingEnabled'],
        pulumi.decodeBool,
      ),
      isAutoScalingForStorageEnabled: pulumi.decodeOptionalInput(
        map['isAutoScalingForStorageEnabled'],
        pulumi.decodeBool,
      ),
      isBackupRetentionLocked: pulumi.decodeOptionalInput(
        map['isBackupRetentionLocked'],
        pulumi.decodeBool,
      ),
      isLocalDataGuardEnabled: pulumi.decodeOptionalInput(
        map['isLocalDataGuardEnabled'],
        pulumi.decodeBool,
      ),
      isMtlsConnectionRequired: pulumi.decodeOptionalInput(
        map['isMtlsConnectionRequired'],
        pulumi.decodeBool,
      ),
      isRefreshableClone: pulumi.decodeOptionalInput(
        map['isRefreshableClone'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      localAdgAutoFailoverMaxDataLossLimit: pulumi.decodeOptionalInput(
        map['localAdgAutoFailoverMaxDataLossLimit'],
        pulumi.decodeInt,
      ),
      longTermBackupSchedule: pulumi.decodeOptionalObjectInput(
        map['longTermBackupSchedule'],
        AutonomousDatabaseLongTermBackupSchedule.fromMap,
      ),
      ncharacterSet: pulumi.decodeOptionalInput(
        map['ncharacterSet'],
        pulumi.decodeString,
      ),
      ociResourceAnchorName: pulumi.decodeOptionalInput(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptionalInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      odbNetworkArn: pulumi.decodeOptionalInput(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      odbNetworkId: pulumi.decodeOptionalInput(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
      openMode: pulumi.decodeOptionalInput(
        map['openMode'],
        pulumi.decodeString,
      ),
      percentProgress: pulumi.decodeOptionalInput(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      permissionLevel: pulumi.decodeOptionalInput(
        map['permissionLevel'],
        pulumi.decodeString,
      ),
      privateEndpoint: pulumi.decodeOptionalInput(
        map['privateEndpoint'],
        pulumi.decodeString,
      ),
      privateEndpointIp: pulumi.decodeOptionalInput(
        map['privateEndpointIp'],
        pulumi.decodeString,
      ),
      privateEndpointLabel: pulumi.decodeOptionalInput(
        map['privateEndpointLabel'],
        pulumi.decodeString,
      ),
      refreshableMode: pulumi.decodeOptionalInput(
        map['refreshableMode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourcePoolLeaderId: pulumi.decodeOptionalInput(
        map['resourcePoolLeaderId'],
        pulumi.decodeString,
      ),
      resourcePoolSummary: pulumi.decodeOptionalObjectInput(
        map['resourcePoolSummary'],
        AutonomousDatabaseResourcePoolSummary.fromMap,
      ),
      scheduledOperations: pulumi.decodeOptionalInput(
        map['scheduledOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          AutonomousDatabaseScheduledOperation.fromMap,
        ),
      ),
      serviceConsoleUrl: pulumi.decodeOptionalInput(
        map['serviceConsoleUrl'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['sourceConfiguration'],
        AutonomousDatabaseSourceConfiguration.fromMap,
      ),
      sourceId: pulumi.decodeOptionalInput(
        map['sourceId'],
        pulumi.decodeString,
      ),
      sqlWebDeveloperUrl: pulumi.decodeOptionalInput(
        map['sqlWebDeveloperUrl'],
        pulumi.decodeString,
      ),
      standbyAllowlistedIps: pulumi.decodeOptionalInput(
        map['standbyAllowlistedIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      standbyAllowlistedIpsSource: pulumi.decodeOptionalInput(
        map['standbyAllowlistedIpsSource'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeOfAutoRefreshStart: pulumi.decodeOptionalInput(
        map['timeOfAutoRefreshStart'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AutonomousDatabaseTimeouts.fromMap,
      ),
      transportableTablespace: pulumi.decodeOptionalObjectInput(
        map['transportableTablespace'],
        AutonomousDatabaseTransportableTablespace.fromMap,
      ),
    );
  }
}
