// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instances_instance_setting_active_directory_config.dart';
import 'get_database_instances_instance_setting_advanced_machine_feature.dart';
import 'get_database_instances_instance_setting_backup_configuration.dart';
import 'get_database_instances_instance_setting_connection_pool_config.dart';
import 'get_database_instances_instance_setting_data_cache_config.dart';
import 'get_database_instances_instance_setting_database_flag.dart';
import 'get_database_instances_instance_setting_deny_maintenance_period.dart';
import 'get_database_instances_instance_setting_entraid_config.dart';
import 'get_database_instances_instance_setting_final_backup_config.dart';
import 'get_database_instances_instance_setting_insights_config.dart';
import 'get_database_instances_instance_setting_ip_configuration.dart';
import 'get_database_instances_instance_setting_location_preference.dart';
import 'get_database_instances_instance_setting_maintenance_window.dart';
import 'get_database_instances_instance_setting_password_validation_policy.dart';
import 'get_database_instances_instance_setting_performance_capture_config.dart';
import 'get_database_instances_instance_setting_read_pool_auto_scale_config.dart';
import 'get_database_instances_instance_setting_sql_server_audit_config.dart';

class const GetDatabaseInstancesInstanceSetting({
  /// This specifies when the instance should be active. Can be either ALWAYS, NEVER or ON_DEMAND.
  required final pulumi.Input<String> activationPolicy,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingActiveDirectoryConfig>
  >
  activeDirectoryConfigs,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingAdvancedMachineFeature>
  >
  advancedMachineFeatures,

  /// Enables Automatic Version Upgrade feature. Can be used with MySQL only.
  required final pulumi.Input<bool> autoUpgradeEnabled,

  /// The availability type of the Cloud SQL instance, high availability
  /// (REGIONAL) or single zone (ZONAL). For all instances, ensure that
  /// settings.backup_configuration.enabled is set to true.
  /// For MySQL instances, ensure that settings.backup_configuration.binary_log_enabled is set to true.
  /// For Postgres instances, ensure that settings.backup_configuration.point_in_time_recovery_enabled
  /// is set to true. Defaults to ZONAL.
  /// For read pool instances, this field is read-only. The availability type is changed by specifying
  /// the number of nodes (node_count).
  required final pulumi.Input<String> availabilityType,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingBackupConfiguration>
  >
  backupConfigurations,

  /// The name of server instance collation.
  required final pulumi.Input<String> collation,

  /// The managed connection pool setting for a Cloud SQL instance.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingConnectionPoolConfig>
  >
  connectionPoolConfigs,

  /// Enables the enforcement of Cloud SQL Auth Proxy or Cloud SQL connectors for all the connections. If enabled, all the direct connections are rejected.
  required final pulumi.Input<String> connectorEnforcement,

  /// Allows using ExecuteSql API to connect to the instance. Disallowed when unspecified.
  required final pulumi.Input<String> dataApiAccess,

  /// Data cache configurations.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingDataCacheConfig>
  >
  dataCacheConfigs,

  /// Provisioned number of I/O operations per second for the data disk. This field is only used for HYPERDISK_BALANCED disk types.
  required final pulumi.Input<int> dataDiskProvisionedIops,

  /// Provisioned throughput measured in MiB per second for the data disk. This field is only used for HYPERDISK_BALANCED disk types.
  required final pulumi.Input<int> dataDiskProvisionedThroughput,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingDatabaseFlag>
  >
  databaseFlags,

  /// Configuration to protect against accidental instance deletion.
  required final pulumi.Input<bool> deletionProtectionEnabled,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingDenyMaintenancePeriod>
  >
  denyMaintenancePeriods,

  /// Enables auto-resizing of the storage size. Defaults to true.
  required final pulumi.Input<bool> diskAutoresize,

  /// The maximum size, in GB, to which storage capacity can be automatically increased. The default value is 0, which specifies that there is no limit.
  required final pulumi.Input<int> diskAutoresizeLimit,

  /// The size of data disk, in GB. The size of a running instance can be increased, or reduced when diskAutoresize is disabled (this triggers an in-place storage shrink, which restarts the instance). The minimum value is 10GB for PD_SSD, PD_HDD and 20GB for HYPERDISK_BALANCED.
  required final pulumi.Input<int> diskSize,

  /// The type of supported data disk is tier dependent and can be PD_SSD or PD_HDD or HYPERDISK_BALANCED.
  required final pulumi.Input<String> diskType,

  /// The edition of the instance, can be ENTERPRISE or ENTERPRISE_PLUS.
  required final pulumi.Input<String> edition,

  /// The availability type of the Cloud SQL instance, high availability
  /// (REGIONAL) or single zone (ZONAL). This field always contains the value that is reported by the
  /// API (for read pools, effectiveAvailabilityType may differ from availability_type).
  required final pulumi.Input<String> effectiveAvailabilityType,

  /// Enables Dataplex Integration.
  required final pulumi.Input<bool> enableDataplexIntegration,

  /// Enables Vertex AI Integration.
  required final pulumi.Input<bool> enableGoogleMlIntegration,

  /// The Microsoft Entra ID configuration for the SQL Server instance.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingEntraidConfig>
  >
  entraidConfigs,

  /// Config used to determine the final backup settings for the instance
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingFinalBackupConfig>
  >
  finalBackupConfigs,

  /// Configuration of Query Insights.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingInsightsConfig>
  >
  insightsConfigs,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingIpConfiguration>
  >
  ipConfigurations,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingLocationPreference>
  >
  locationPreferences,

  /// Declares a one-hour maintenance window when an Instance can automatically restart to apply updates. The maintenance window is specified in UTC time.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingMaintenanceWindow>
  >
  maintenanceWindows,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingPasswordValidationPolicy>
  >
  passwordValidationPolicies,

  /// Configuration of Performance Capture.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingPerformanceCaptureConfig>
  >
  performanceCaptureConfigs,

  /// Pricing plan for this instance, can only be PER_USE.
  required final pulumi.Input<String> pricingPlan,

  /// Configuration of Read Pool Auto Scale.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfig>
  >
  readPoolAutoScaleConfigs,

  /// The acceptable replication lag, in seconds, after which a read replica recreates itself. The lag must persist for at least five minutes before recreation is triggered. This is a replica level field, and must be between 300 seconds (five minutes) and 31536000 seconds (one year).
  required final pulumi.Input<int> replicationLagMaxSeconds,

  /// When this parameter is set to true, Cloud SQL retains backups of the instance even after the instance is deleted. The ON_DEMAND backup will be retained until customer deletes the backup or the project. The AUTOMATED backup will be retained based on the backups retention setting.
  required final pulumi.Input<bool> retainBackupsOnDelete,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingSqlServerAuditConfig>
  >
  sqlServerAuditConfigs,

  /// To filter out the Cloud SQL instances based on the tier(or machine type) of the database instances.
  required final pulumi.Input<String> tier,

  /// The timeZone to be used by the database engine (supported only for SQL Server), in SQL Server timezone format.
  required final pulumi.Input<String> timeZone,

  /// A set of key/value user label pairs to assign to the instance.
  required final pulumi.Input<Map<String, String>> userLabels,

  /// Used to make sure changes to the settings block are atomic.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationPolicy': activationPolicy,
      'activeDirectoryConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingActiveDirectoryConfig>,
            List<Map<String, dynamic>>
          >(
            activeDirectoryConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingActiveDirectoryConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'advancedMachineFeatures':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingAdvancedMachineFeature>,
            List<Map<String, dynamic>>
          >(
            advancedMachineFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingAdvancedMachineFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoUpgradeEnabled': autoUpgradeEnabled,
      'availabilityType': availabilityType,
      'backupConfigurations':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingBackupConfiguration>,
            List<Map<String, dynamic>>
          >(
            backupConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingBackupConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'collation': collation,
      'connectionPoolConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingConnectionPoolConfig>,
            List<Map<String, dynamic>>
          >(
            connectionPoolConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingConnectionPoolConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectorEnforcement': connectorEnforcement,
      'dataApiAccess': dataApiAccess,
      'dataCacheConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingDataCacheConfig>,
            List<Map<String, dynamic>>
          >(
            dataCacheConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingDataCacheConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataDiskProvisionedIops': dataDiskProvisionedIops,
      'dataDiskProvisionedThroughput': dataDiskProvisionedThroughput,
      'databaseFlags':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingDatabaseFlag>,
            List<Map<String, dynamic>>
          >(
            databaseFlags,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingDatabaseFlag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionProtectionEnabled': deletionProtectionEnabled,
      'denyMaintenancePeriods':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingDenyMaintenancePeriod>,
            List<Map<String, dynamic>>
          >(
            denyMaintenancePeriods,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingDenyMaintenancePeriod,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskAutoresize': diskAutoresize,
      'diskAutoresizeLimit': diskAutoresizeLimit,
      'diskSize': diskSize,
      'diskType': diskType,
      'edition': edition,
      'effectiveAvailabilityType': effectiveAvailabilityType,
      'enableDataplexIntegration': enableDataplexIntegration,
      'enableGoogleMlIntegration': enableGoogleMlIntegration,
      'entraidConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingEntraidConfig>,
            List<Map<String, dynamic>>
          >(
            entraidConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingEntraidConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'finalBackupConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingFinalBackupConfig>,
            List<Map<String, dynamic>>
          >(
            finalBackupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingFinalBackupConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'insightsConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingInsightsConfig>,
            List<Map<String, dynamic>>
          >(
            insightsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingInsightsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'locationPreferences':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingLocationPreference>,
            List<Map<String, dynamic>>
          >(
            locationPreferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingLocationPreference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceWindows':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'passwordValidationPolicies':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingPasswordValidationPolicy>,
            List<Map<String, dynamic>>
          >(
            passwordValidationPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingPasswordValidationPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'performanceCaptureConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingPerformanceCaptureConfig>,
            List<Map<String, dynamic>>
          >(
            performanceCaptureConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingPerformanceCaptureConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pricingPlan': pricingPlan,
      'readPoolAutoScaleConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfig>,
            List<Map<String, dynamic>>
          >(
            readPoolAutoScaleConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicationLagMaxSeconds': replicationLagMaxSeconds,
      'retainBackupsOnDelete': retainBackupsOnDelete,
      'sqlServerAuditConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingSqlServerAuditConfig>,
            List<Map<String, dynamic>>
          >(
            sqlServerAuditConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingSqlServerAuditConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tier': tier,
      'timeZone': timeZone,
      'userLabels': userLabels,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationPolicy: pulumi.decodeInput(
        map['activationPolicy'],
        pulumi.decodeString,
      ),
      activeDirectoryConfigs: pulumi.decodeInput(
        map['activeDirectoryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingActiveDirectoryConfig.fromMap,
        ),
      ),
      advancedMachineFeatures: pulumi.decodeInput(
        map['advancedMachineFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingAdvancedMachineFeature.fromMap,
        ),
      ),
      autoUpgradeEnabled: pulumi.decodeInput(
        map['autoUpgradeEnabled'],
        pulumi.decodeBool,
      ),
      availabilityType: pulumi.decodeInput(
        map['availabilityType'],
        pulumi.decodeString,
      ),
      backupConfigurations: pulumi.decodeInput(
        map['backupConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingBackupConfiguration.fromMap,
        ),
      ),
      collation: pulumi.decodeInput(map['collation'], pulumi.decodeString),
      connectionPoolConfigs: pulumi.decodeInput(
        map['connectionPoolConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingConnectionPoolConfig.fromMap,
        ),
      ),
      connectorEnforcement: pulumi.decodeInput(
        map['connectorEnforcement'],
        pulumi.decodeString,
      ),
      dataApiAccess: pulumi.decodeInput(
        map['dataApiAccess'],
        pulumi.decodeString,
      ),
      dataCacheConfigs: pulumi.decodeInput(
        map['dataCacheConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingDataCacheConfig.fromMap,
        ),
      ),
      dataDiskProvisionedIops: pulumi.decodeInput(
        map['dataDiskProvisionedIops'],
        pulumi.decodeInt,
      ),
      dataDiskProvisionedThroughput: pulumi.decodeInput(
        map['dataDiskProvisionedThroughput'],
        pulumi.decodeInt,
      ),
      databaseFlags: pulumi.decodeInput(
        map['databaseFlags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingDatabaseFlag.fromMap,
        ),
      ),
      deletionProtectionEnabled: pulumi.decodeInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      denyMaintenancePeriods: pulumi.decodeInput(
        map['denyMaintenancePeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingDenyMaintenancePeriod.fromMap,
        ),
      ),
      diskAutoresize: pulumi.decodeInput(
        map['diskAutoresize'],
        pulumi.decodeBool,
      ),
      diskAutoresizeLimit: pulumi.decodeInput(
        map['diskAutoresizeLimit'],
        pulumi.decodeInt,
      ),
      diskSize: pulumi.decodeInput(map['diskSize'], pulumi.decodeInt),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      edition: pulumi.decodeInput(map['edition'], pulumi.decodeString),
      effectiveAvailabilityType: pulumi.decodeInput(
        map['effectiveAvailabilityType'],
        pulumi.decodeString,
      ),
      enableDataplexIntegration: pulumi.decodeInput(
        map['enableDataplexIntegration'],
        pulumi.decodeBool,
      ),
      enableGoogleMlIntegration: pulumi.decodeInput(
        map['enableGoogleMlIntegration'],
        pulumi.decodeBool,
      ),
      entraidConfigs: pulumi.decodeInput(
        map['entraidConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingEntraidConfig.fromMap,
        ),
      ),
      finalBackupConfigs: pulumi.decodeInput(
        map['finalBackupConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingFinalBackupConfig.fromMap,
        ),
      ),
      insightsConfigs: pulumi.decodeInput(
        map['insightsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingInsightsConfig.fromMap,
        ),
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingIpConfiguration.fromMap,
        ),
      ),
      locationPreferences: pulumi.decodeInput(
        map['locationPreferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingLocationPreference.fromMap,
        ),
      ),
      maintenanceWindows: pulumi.decodeInput(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingMaintenanceWindow.fromMap,
        ),
      ),
      passwordValidationPolicies: pulumi.decodeInput(
        map['passwordValidationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingPasswordValidationPolicy.fromMap,
        ),
      ),
      performanceCaptureConfigs: pulumi.decodeInput(
        map['performanceCaptureConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingPerformanceCaptureConfig.fromMap,
        ),
      ),
      pricingPlan: pulumi.decodeInput(map['pricingPlan'], pulumi.decodeString),
      readPoolAutoScaleConfigs: pulumi.decodeInput(
        map['readPoolAutoScaleConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfig.fromMap,
        ),
      ),
      replicationLagMaxSeconds: pulumi.decodeInput(
        map['replicationLagMaxSeconds'],
        pulumi.decodeInt,
      ),
      retainBackupsOnDelete: pulumi.decodeInput(
        map['retainBackupsOnDelete'],
        pulumi.decodeBool,
      ),
      sqlServerAuditConfigs: pulumi.decodeInput(
        map['sqlServerAuditConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingSqlServerAuditConfig.fromMap,
        ),
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      userLabels: pulumi.decodeInput(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
