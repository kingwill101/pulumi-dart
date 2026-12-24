// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_databases_autonomous_database_property_apex_detail.dart';
import 'get_autonomous_databases_autonomous_database_property_connection_string.dart';
import 'get_autonomous_databases_autonomous_database_property_connection_url.dart';
import 'get_autonomous_databases_autonomous_database_property_customer_contact.dart';
import 'get_autonomous_databases_autonomous_database_property_local_standby_db.dart';
import 'get_autonomous_databases_autonomous_database_property_scheduled_operation_detail.dart';

class const GetAutonomousDatabasesAutonomousDatabaseProperty({
  /// The amount of storage currently being used for user and system data, in
  /// terabytes.
  required final pulumi.Input<double> actualUsedDataStorageSizeTb,

  /// The amount of storage currently allocated for the database tables and
  /// billed for, rounded up in terabytes.
  required final pulumi.Input<double> allocatedStorageSizeTb,

  /// Oracle APEX Application Development.
  /// https://docs.oracle.com/en-us/iaas/api/#/en/database/20160918/datatypes/AutonomousDatabaseApex
  required final pulumi.Input<
    List<GetAutonomousDatabasesAutonomousDatabasePropertyApexDetail>
  >
  apexDetails,

  /// This field indicates the status of Data Guard and Access control for the
  /// Autonomous Database. The field's value is null if Data Guard is disabled
  /// or Access Control is disabled. The field's value is TRUE if both Data Guard
  /// and Access Control are enabled, and the Autonomous Database is using
  /// primary IP access control list (ACL) for standby. The field's value is
  /// FALSE if both Data Guard and Access Control are enabled, and the Autonomous
  /// Database is using a different IP access control list (ACL) for standby
  /// compared to primary.
  required final pulumi.Input<bool> arePrimaryAllowlistedIpsUsed,

  /// The Autonomous Container Database OCID.
  required final pulumi.Input<String> autonomousContainerDatabaseId,

  /// The list of available Oracle Database upgrade versions for an Autonomous
  /// Database.
  required final pulumi.Input<List<String>> availableUpgradeVersions,

  /// The retention period for the Autonomous Database. This field is specified
  /// in days, can range from 1 day to 60 days, and has a default value of
  /// 60 days.
  required final pulumi.Input<int> backupRetentionPeriodDays,

  /// The character set for the Autonomous Database. The default is AL32UTF8.
  required final pulumi.Input<String> characterSet,

  /// The number of compute servers for the Autonomous Database.
  required final pulumi.Input<double> computeCount,

  /// The connection string used to connect to the Autonomous Database.
  /// https://docs.oracle.com/en-us/iaas/api/#/en/database/20160918/datatypes/AutonomousDatabaseConnectionStrings
  required final pulumi.Input<
    List<GetAutonomousDatabasesAutonomousDatabasePropertyConnectionString>
  >
  connectionStrings,

  /// The URLs for accessing Oracle Application Express (APEX) and SQL Developer
  /// Web with a browser from a Compute instance.
  /// https://docs.oracle.com/en-us/iaas/api/#/en/database/20160918/datatypes/AutonomousDatabaseConnectionUrls
  required final pulumi.Input<
    List<GetAutonomousDatabasesAutonomousDatabasePropertyConnectionUrl>
  >
  connectionUrls,

  /// The number of CPU cores to be made available to the database.
  required final pulumi.Input<int> cpuCoreCount,

  /// The list of customer contacts.
  required final pulumi.Input<
    List<GetAutonomousDatabasesAutonomousDatabasePropertyCustomerContact>
  >
  customerContacts,

  /// The current state of the Data Safe registration for the
  /// Autonomous Database.
  /// Possible values:
  /// DATA_SAFE_STATE_UNSPECIFIED
  /// REGISTERING
  /// REGISTERED
  /// DEREGISTERING
  /// NOT_REGISTERED
  /// FAILED
  required final pulumi.Input<String> dataSafeState,

  /// The size of the data stored in the database, in gigabytes.
  required final pulumi.Input<int> dataStorageSizeGb,

  /// The size of the data stored in the database, in terabytes.
  required final pulumi.Input<int> dataStorageSizeTb,

  /// The current state of database management for the Autonomous Database.
  /// Possible values:
  /// DATABASE_MANAGEMENT_STATE_UNSPECIFIED
  /// ENABLING
  /// ENABLED
  /// DISABLING
  /// NOT_ENABLED
  /// FAILED_ENABLING
  /// FAILED_DISABLING
  required final pulumi.Input<String> databaseManagementState,

  /// The edition of the Autonomous Databases.
  /// Possible values:
  /// DATABASE_EDITION_UNSPECIFIED
  /// STANDARD_EDITION
  /// ENTERPRISE_EDITION
  required final pulumi.Input<String> dbEdition,

  /// The Oracle Database version for the Autonomous Database.
  required final pulumi.Input<String> dbVersion,

  /// Possible values:
  /// DB_WORKLOAD_UNSPECIFIED
  /// OLTP
  /// DW
  /// AJD
  /// APEX
  required final pulumi.Input<String> dbWorkload,

  /// This field indicates the number of seconds of data loss during a Data
  /// Guard failover.
  required final pulumi.Input<String> failedDataRecoveryDuration,

  /// This field indicates if auto scaling is enabled for the Autonomous Database
  /// CPU core count.
  required final pulumi.Input<bool> isAutoScalingEnabled,

  /// This field indicates whether the Autonomous Database has local (in-region)
  /// Data Guard enabled.
  required final pulumi.Input<bool> isLocalDataGuardEnabled,

  /// This field indicates if auto scaling is enabled for the Autonomous Database
  /// storage.
  required final pulumi.Input<bool> isStorageAutoScalingEnabled,

  /// The license type used for the Autonomous Database.
  /// Possible values:
  /// LICENSE_TYPE_UNSPECIFIED
  /// LICENSE_INCLUDED
  /// BRING_YOUR_OWN_LICENSE
  required final pulumi.Input<String> licenseType,

  /// The details of the current lifestyle state of the Autonomous Database.
  required final pulumi.Input<String> lifecycleDetails,

  /// This field indicates the maximum data loss limit for an Autonomous
  /// Database, in seconds.
  required final pulumi.Input<int> localAdgAutoFailoverMaxDataLossLimit,

  /// This field indicates the local disaster recovery (DR) type of an
  /// Autonomous Database.
  /// Possible values:
  /// LOCAL_DISASTER_RECOVERY_TYPE_UNSPECIFIED
  /// ADG
  /// BACKUP_BASED
  required final pulumi.Input<String> localDisasterRecoveryType,

  /// Autonomous Data Guard standby database details.
  /// https://docs.oracle.com/en-us/iaas/api/#/en/database/20160918/datatypes/AutonomousDatabaseStandbySummary
  required final pulumi.Input<
    List<GetAutonomousDatabasesAutonomousDatabasePropertyLocalStandbyDb>
  >
  localStandbyDbs,

  /// The date and time when maintenance will begin.
  required final pulumi.Input<String> maintenanceBeginTime,

  /// The date and time when maintenance will end.
  required final pulumi.Input<String> maintenanceEndTime,

  /// The maintenance schedule of the Autonomous Database.
  /// Possible values:
  /// MAINTENANCE_SCHEDULE_TYPE_UNSPECIFIED
  /// EARLY
  /// REGULAR
  required final pulumi.Input<String> maintenanceScheduleType,

  /// The amount of memory enabled per ECPU, in gigabytes.
  required final pulumi.Input<int> memoryPerOracleComputeUnitGbs,

  /// The memory assigned to in-memory tables in an Autonomous Database.
  required final pulumi.Input<int> memoryTableGbs,

  /// This field specifies if the Autonomous Database requires mTLS connections.
  required final pulumi.Input<bool> mtlsConnectionRequired,

  /// The national character set for the Autonomous Database. The default is
  /// AL16UTF16.
  required final pulumi.Input<String> nCharacterSet,

  /// The long term backup schedule of the Autonomous Database.
  required final pulumi.Input<String> nextLongTermBackupTime,

  /// The Oracle Cloud Infrastructure link for the Autonomous Database.
  required final pulumi.Input<String> ociUrl,

  /// OCID of the Autonomous Database.
  /// https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm#Oracle
  required final pulumi.Input<String> ocid,

  /// This field indicates the current mode of the Autonomous Database.
  /// Possible values:
  /// OPEN_MODE_UNSPECIFIED
  /// READ_ONLY
  /// READ_WRITE
  required final pulumi.Input<String> openMode,

  /// Possible values:
  /// OPERATIONS_INSIGHTS_STATE_UNSPECIFIED
  /// ENABLING
  /// ENABLED
  /// DISABLING
  /// NOT_ENABLED
  /// FAILED_ENABLING
  /// FAILED_DISABLING
  required final pulumi.Input<String> operationsInsightsState,

  /// The list of OCIDs of standby databases located in Autonomous Data Guard
  /// remote regions that are associated with the source database.
  required final pulumi.Input<List<String>> peerDbIds,

  /// The permission level of the Autonomous Database.
  /// Possible values:
  /// PERMISSION_LEVEL_UNSPECIFIED
  /// RESTRICTED
  /// UNRESTRICTED
  required final pulumi.Input<String> permissionLevel,

  /// The private endpoint for the Autonomous Database.
  required final pulumi.Input<String> privateEndpoint,

  /// The private endpoint IP address for the Autonomous Database.
  required final pulumi.Input<String> privateEndpointIp,

  /// The private endpoint label for the Autonomous Database.
  required final pulumi.Input<String> privateEndpointLabel,

  /// The refresh mode of the cloned Autonomous Database.
  /// Possible values:
  /// REFRESHABLE_MODE_UNSPECIFIED
  /// AUTOMATIC
  /// MANUAL
  required final pulumi.Input<String> refreshableMode,

  /// The refresh State of the clone.
  /// Possible values:
  /// REFRESHABLE_STATE_UNSPECIFIED
  /// REFRESHING
  /// NOT_REFRESHING
  required final pulumi.Input<String> refreshableState,

  /// The Data Guard role of the Autonomous Database.
  /// Possible values:
  /// ROLE_UNSPECIFIED
  /// PRIMARY
  /// STANDBY
  /// DISABLED_STANDBY
  /// BACKUP_COPY
  /// SNAPSHOT_STANDBY
  required final pulumi.Input<String> role,

  /// The list and details of the scheduled operations of the Autonomous
  /// Database.
  required final pulumi.Input<
    List<
      GetAutonomousDatabasesAutonomousDatabasePropertyScheduledOperationDetail
    >
  >
  scheduledOperationDetails,

  /// The ID of the Oracle Cloud Infrastructure vault secret.
  required final pulumi.Input<String> secretId,

  /// The SQL Web Developer URL for the Autonomous Database.
  required final pulumi.Input<String> sqlWebDeveloperUrl,

  /// Possible values:
  /// STATE_UNSPECIFIED
  /// PROVISIONING
  /// AVAILABLE
  /// STOPPING
  /// STOPPED
  /// STARTING
  /// TERMINATING
  /// TERMINATED
  /// UNAVAILABLE
  /// RESTORE_IN_PROGRESS
  /// RESTORE_FAILED
  /// BACKUP_IN_PROGRESS
  /// SCALE_IN_PROGRESS
  /// AVAILABLE_NEEDS_ATTENTION
  /// UPDATING
  /// MAINTENANCE_IN_PROGRESS
  /// RESTARTING
  /// RECREATING
  /// ROLE_CHANGE_IN_PROGRESS
  /// UPGRADING
  /// INACCESSIBLE
  /// STANDBY
  required final pulumi.Input<String> state,

  /// The list of available regions that can be used to create a clone for the
  /// Autonomous Database.
  required final pulumi.Input<List<String>> supportedCloneRegions,

  /// The storage space used by automatic backups of Autonomous Database, in
  /// gigabytes.
  required final pulumi.Input<double> totalAutoBackupStorageSizeGbs,

  /// The storage space used by Autonomous Database, in gigabytes.
  required final pulumi.Input<int> usedDataStorageSizeTbs,

  /// The ID of the Oracle Cloud Infrastructure vault.
  required final pulumi.Input<String> vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualUsedDataStorageSizeTb': actualUsedDataStorageSizeTb,
      'allocatedStorageSizeTb': allocatedStorageSizeTb,
      'apexDetails':
          pulumi.Input.mapInputValue<
            List<GetAutonomousDatabasesAutonomousDatabasePropertyApexDetail>,
            List<Map<String, dynamic>>
          >(
            apexDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabasePropertyApexDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arePrimaryAllowlistedIpsUsed': arePrimaryAllowlistedIpsUsed,
      'autonomousContainerDatabaseId': autonomousContainerDatabaseId,
      'availableUpgradeVersions': availableUpgradeVersions,
      'backupRetentionPeriodDays': backupRetentionPeriodDays,
      'characterSet': characterSet,
      'computeCount': computeCount,
      'connectionStrings':
          pulumi.Input.mapInputValue<
            List<
              GetAutonomousDatabasesAutonomousDatabasePropertyConnectionString
            >,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabasePropertyConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionUrls':
          pulumi.Input.mapInputValue<
            List<GetAutonomousDatabasesAutonomousDatabasePropertyConnectionUrl>,
            List<Map<String, dynamic>>
          >(
            connectionUrls,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabasePropertyConnectionUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cpuCoreCount': cpuCoreCount,
      'customerContacts':
          pulumi.Input.mapInputValue<
            List<
              GetAutonomousDatabasesAutonomousDatabasePropertyCustomerContact
            >,
            List<Map<String, dynamic>>
          >(
            customerContacts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabasePropertyCustomerContact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSafeState': dataSafeState,
      'dataStorageSizeGb': dataStorageSizeGb,
      'dataStorageSizeTb': dataStorageSizeTb,
      'databaseManagementState': databaseManagementState,
      'dbEdition': dbEdition,
      'dbVersion': dbVersion,
      'dbWorkload': dbWorkload,
      'failedDataRecoveryDuration': failedDataRecoveryDuration,
      'isAutoScalingEnabled': isAutoScalingEnabled,
      'isLocalDataGuardEnabled': isLocalDataGuardEnabled,
      'isStorageAutoScalingEnabled': isStorageAutoScalingEnabled,
      'licenseType': licenseType,
      'lifecycleDetails': lifecycleDetails,
      'localAdgAutoFailoverMaxDataLossLimit':
          localAdgAutoFailoverMaxDataLossLimit,
      'localDisasterRecoveryType': localDisasterRecoveryType,
      'localStandbyDbs':
          pulumi.Input.mapInputValue<
            List<
              GetAutonomousDatabasesAutonomousDatabasePropertyLocalStandbyDb
            >,
            List<Map<String, dynamic>>
          >(
            localStandbyDbs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabasePropertyLocalStandbyDb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceBeginTime': maintenanceBeginTime,
      'maintenanceEndTime': maintenanceEndTime,
      'maintenanceScheduleType': maintenanceScheduleType,
      'memoryPerOracleComputeUnitGbs': memoryPerOracleComputeUnitGbs,
      'memoryTableGbs': memoryTableGbs,
      'mtlsConnectionRequired': mtlsConnectionRequired,
      'nCharacterSet': nCharacterSet,
      'nextLongTermBackupTime': nextLongTermBackupTime,
      'ociUrl': ociUrl,
      'ocid': ocid,
      'openMode': openMode,
      'operationsInsightsState': operationsInsightsState,
      'peerDbIds': peerDbIds,
      'permissionLevel': permissionLevel,
      'privateEndpoint': privateEndpoint,
      'privateEndpointIp': privateEndpointIp,
      'privateEndpointLabel': privateEndpointLabel,
      'refreshableMode': refreshableMode,
      'refreshableState': refreshableState,
      'role': role,
      'scheduledOperationDetails':
          pulumi.Input.mapInputValue<
            List<
              GetAutonomousDatabasesAutonomousDatabasePropertyScheduledOperationDetail
            >,
            List<Map<String, dynamic>>
          >(
            scheduledOperationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabasePropertyScheduledOperationDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretId': secretId,
      'sqlWebDeveloperUrl': sqlWebDeveloperUrl,
      'state': state,
      'supportedCloneRegions': supportedCloneRegions,
      'totalAutoBackupStorageSizeGbs': totalAutoBackupStorageSizeGbs,
      'usedDataStorageSizeTbs': usedDataStorageSizeTbs,
      'vaultId': vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualUsedDataStorageSizeTb: pulumi.decodeInput(
        map['actualUsedDataStorageSizeTb'],
        pulumi.decodeNumber,
      ),
      allocatedStorageSizeTb: pulumi.decodeInput(
        map['allocatedStorageSizeTb'],
        pulumi.decodeNumber,
      ),
      apexDetails: pulumi.decodeInput(
        map['apexDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabasePropertyApexDetail.fromMap,
        ),
      ),
      arePrimaryAllowlistedIpsUsed: pulumi.decodeInput(
        map['arePrimaryAllowlistedIpsUsed'],
        pulumi.decodeBool,
      ),
      autonomousContainerDatabaseId: pulumi.decodeInput(
        map['autonomousContainerDatabaseId'],
        pulumi.decodeString,
      ),
      availableUpgradeVersions: pulumi.decodeInput(
        map['availableUpgradeVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupRetentionPeriodDays: pulumi.decodeInput(
        map['backupRetentionPeriodDays'],
        pulumi.decodeInt,
      ),
      characterSet: pulumi.decodeInput(
        map['characterSet'],
        pulumi.decodeString,
      ),
      computeCount: pulumi.decodeInput(
        map['computeCount'],
        pulumi.decodeNumber,
      ),
      connectionStrings: pulumi.decodeInput(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabasePropertyConnectionString
              .fromMap,
        ),
      ),
      connectionUrls: pulumi.decodeInput(
        map['connectionUrls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabasePropertyConnectionUrl.fromMap,
        ),
      ),
      cpuCoreCount: pulumi.decodeInput(map['cpuCoreCount'], pulumi.decodeInt),
      customerContacts: pulumi.decodeInput(
        map['customerContacts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabasePropertyCustomerContact
              .fromMap,
        ),
      ),
      dataSafeState: pulumi.decodeInput(
        map['dataSafeState'],
        pulumi.decodeString,
      ),
      dataStorageSizeGb: pulumi.decodeInput(
        map['dataStorageSizeGb'],
        pulumi.decodeInt,
      ),
      dataStorageSizeTb: pulumi.decodeInput(
        map['dataStorageSizeTb'],
        pulumi.decodeInt,
      ),
      databaseManagementState: pulumi.decodeInput(
        map['databaseManagementState'],
        pulumi.decodeString,
      ),
      dbEdition: pulumi.decodeInput(map['dbEdition'], pulumi.decodeString),
      dbVersion: pulumi.decodeInput(map['dbVersion'], pulumi.decodeString),
      dbWorkload: pulumi.decodeInput(map['dbWorkload'], pulumi.decodeString),
      failedDataRecoveryDuration: pulumi.decodeInput(
        map['failedDataRecoveryDuration'],
        pulumi.decodeString,
      ),
      isAutoScalingEnabled: pulumi.decodeInput(
        map['isAutoScalingEnabled'],
        pulumi.decodeBool,
      ),
      isLocalDataGuardEnabled: pulumi.decodeInput(
        map['isLocalDataGuardEnabled'],
        pulumi.decodeBool,
      ),
      isStorageAutoScalingEnabled: pulumi.decodeInput(
        map['isStorageAutoScalingEnabled'],
        pulumi.decodeBool,
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      lifecycleDetails: pulumi.decodeInput(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      localAdgAutoFailoverMaxDataLossLimit: pulumi.decodeInput(
        map['localAdgAutoFailoverMaxDataLossLimit'],
        pulumi.decodeInt,
      ),
      localDisasterRecoveryType: pulumi.decodeInput(
        map['localDisasterRecoveryType'],
        pulumi.decodeString,
      ),
      localStandbyDbs: pulumi.decodeInput(
        map['localStandbyDbs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabasePropertyLocalStandbyDb
              .fromMap,
        ),
      ),
      maintenanceBeginTime: pulumi.decodeInput(
        map['maintenanceBeginTime'],
        pulumi.decodeString,
      ),
      maintenanceEndTime: pulumi.decodeInput(
        map['maintenanceEndTime'],
        pulumi.decodeString,
      ),
      maintenanceScheduleType: pulumi.decodeInput(
        map['maintenanceScheduleType'],
        pulumi.decodeString,
      ),
      memoryPerOracleComputeUnitGbs: pulumi.decodeInput(
        map['memoryPerOracleComputeUnitGbs'],
        pulumi.decodeInt,
      ),
      memoryTableGbs: pulumi.decodeInput(
        map['memoryTableGbs'],
        pulumi.decodeInt,
      ),
      mtlsConnectionRequired: pulumi.decodeInput(
        map['mtlsConnectionRequired'],
        pulumi.decodeBool,
      ),
      nCharacterSet: pulumi.decodeInput(
        map['nCharacterSet'],
        pulumi.decodeString,
      ),
      nextLongTermBackupTime: pulumi.decodeInput(
        map['nextLongTermBackupTime'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      openMode: pulumi.decodeInput(map['openMode'], pulumi.decodeString),
      operationsInsightsState: pulumi.decodeInput(
        map['operationsInsightsState'],
        pulumi.decodeString,
      ),
      peerDbIds: pulumi.decodeInput(
        map['peerDbIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissionLevel: pulumi.decodeInput(
        map['permissionLevel'],
        pulumi.decodeString,
      ),
      privateEndpoint: pulumi.decodeInput(
        map['privateEndpoint'],
        pulumi.decodeString,
      ),
      privateEndpointIp: pulumi.decodeInput(
        map['privateEndpointIp'],
        pulumi.decodeString,
      ),
      privateEndpointLabel: pulumi.decodeInput(
        map['privateEndpointLabel'],
        pulumi.decodeString,
      ),
      refreshableMode: pulumi.decodeInput(
        map['refreshableMode'],
        pulumi.decodeString,
      ),
      refreshableState: pulumi.decodeInput(
        map['refreshableState'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      scheduledOperationDetails: pulumi.decodeInput(
        map['scheduledOperationDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabasePropertyScheduledOperationDetail
              .fromMap,
        ),
      ),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
      sqlWebDeveloperUrl: pulumi.decodeInput(
        map['sqlWebDeveloperUrl'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      supportedCloneRegions: pulumi.decodeInput(
        map['supportedCloneRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      totalAutoBackupStorageSizeGbs: pulumi.decodeInput(
        map['totalAutoBackupStorageSizeGbs'],
        pulumi.decodeNumber,
      ),
      usedDataStorageSizeTbs: pulumi.decodeInput(
        map['usedDataStorageSizeTbs'],
        pulumi.decodeInt,
      ),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
