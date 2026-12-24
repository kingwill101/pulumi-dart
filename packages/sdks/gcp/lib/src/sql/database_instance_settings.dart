// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_instance_settings_active_directory_config.dart';
import 'database_instance_settings_advanced_machine_features.dart';
import 'database_instance_settings_backup_configuration.dart';
import 'database_instance_settings_connection_pool_config.dart';
import 'database_instance_settings_data_cache_config.dart';
import 'database_instance_settings_database_flag.dart';
import 'database_instance_settings_deny_maintenance_period.dart';
import 'database_instance_settings_entraid_config.dart';
import 'database_instance_settings_final_backup_config.dart';
import 'database_instance_settings_insights_config.dart';
import 'database_instance_settings_ip_configuration.dart';
import 'database_instance_settings_location_preference.dart';
import 'database_instance_settings_maintenance_window.dart';
import 'database_instance_settings_password_validation_policy.dart';
import 'database_instance_settings_performance_capture_config.dart';
import 'database_instance_settings_read_pool_auto_scale_config.dart';
import 'database_instance_settings_sql_server_audit_config.dart';

class const DatabaseInstanceSettings({
  /// This specifies when the instance should be
  /// active. Can be either `ALWAYS`, `NEVER` or `ON_DEMAND`.
  final pulumi.Input<String?>? activationPolicy,
  final pulumi.Input<DatabaseInstanceSettingsActiveDirectoryConfig?>?
  activeDirectoryConfig,
  final pulumi.Input<DatabaseInstanceSettingsAdvancedMachineFeatures?>?
  advancedMachineFeatures,

  /// Enables
  /// [Automatic Version Upgrade](https://cloud.google.com/sql/docs/mysql/upgrade-minor-db-version#auto-upgrade)
  /// feature. When this field is set to `true`, Automatic Upgrade is enabled for
  /// `MYSQL_8_0` based minor versions. The `databaseVersion` must be
  /// `MYSQL_8_0_35` or higher. Can be used with MySQL only. Can't be unset or
  /// changed if set to `true`.
  final pulumi.Input<bool?>? autoUpgradeEnabled,

  /// The availability type of the Cloud SQL
  /// instance, high availability (`REGIONAL`) or single zone (`ZONAL`). For all instances, ensure that
  /// `settings.backup_configuration.enabled` is set to `true`.
  /// For MySQL instances, ensure that `settings.backup_configuration.binary_log_enabled` is set to `true`.
  /// For Postgres and SQL Server instances, ensure that `settings.backup_configuration.point_in_time_recovery_enabled`
  /// is set to `true`. Defaults to `ZONAL`.
  /// For read pool instances, this field is read-only. The availability type is changed by specifying
  /// the number of nodes (`nodeCount`).
  final pulumi.Input<String?>? availabilityType,
  final pulumi.Input<DatabaseInstanceSettingsBackupConfiguration?>?
  backupConfiguration,

  /// The name of server instance collation.
  final pulumi.Input<String?>? collation,

  /// The managed connection pool setting for a Cloud SQL instance.
  final pulumi.Input<List<DatabaseInstanceSettingsConnectionPoolConfig>?>?
  connectionPoolConfigs,

  /// Control the enforcement of Cloud SQL Auth Proxy or Cloud SQL connectors for all the connections, can be `REQUIRED` or `NOT_REQUIRED`. If enabled, all the direct connections are rejected.
  final pulumi.Input<String?>? connectorEnforcement,

  /// Configures ExecuteSql API's access to the instance. connections, can be `ALLOW_DATA_API` or `DISALLOW_DATA_API` (default). `ALLOW_DATA_API` allows using ExecuteSql API to connect to the instance. For private IP instances, this allows authorized users to access the instance from the public internet using ExecuteSql API.
  final pulumi.Input<String?>? dataApiAccess,

  /// Data cache configurations.
  final pulumi.Input<DatabaseInstanceSettingsDataCacheConfig?>? dataCacheConfig,

  /// Provisioned number of I/O operations per second for the data disk. This field is only used for `HYPERDISK_BALANCED` disk types.
  final pulumi.Input<int?>? dataDiskProvisionedIops,

  /// Provisioned throughput measured in MiB per second for the data disk. This field is only used for `HYPERDISK_BALANCED` disk types.
  final pulumi.Input<int?>? dataDiskProvisionedThroughput,
  final pulumi.Input<List<DatabaseInstanceSettingsDatabaseFlag>?>?
  databaseFlags,

  /// Enables deletion protection of an instance at the GCP level. Enabling this protection will guard against accidental deletion across all surfaces (API, gcloud, Cloud Console and Terraform) by enabling the [GCP Cloud SQL instance deletion protection](https://cloud.google.com/sql/docs/postgres/deletion-protection). Terraform provider support was introduced in version 4.48.0. Defaults to `false`.
  final pulumi.Input<bool?>? deletionProtectionEnabled,
  final pulumi.Input<DatabaseInstanceSettingsDenyMaintenancePeriod?>?
  denyMaintenancePeriod,

  /// Enables auto-resizing of the storage size. Defaults to `true`. Note that if `diskSize` is set, future `pulumi up` calls will attempt to delete the instance in order to resize the disk to the value specified in diskSize if it has been resized. To avoid this, ensure that `lifecycle.ignore_changes` is applied to `diskSize`.
  final pulumi.Input<bool?>? diskAutoresize,

  /// The maximum size to which storage capacity can be automatically increased. The default value is 0, which specifies that there is no limit.
  final pulumi.Input<int?>? diskAutoresizeLimit,

  /// The size of data disk, in GB. Size of a running instance cannot be reduced but can be increased. The minimum value is 10GB for `PD_SSD`, `PD_HDD` and 20GB for `HYPERDISK_BALANCED`. Note that this value will override the resizing from `diskAutoresize` if that feature is enabled. To avoid this, set `lifecycle.ignore_changes` on this field.
  final pulumi.Input<int?>? diskSize,

  /// The type of data disk: `PD_SSD`, `PD_HDD`, or `HYPERDISK_BALANCED`. Defaults to `PD_SSD`.
  final pulumi.Input<String?>? diskType,

  /// The edition of the instance, can be `ENTERPRISE` or `ENTERPRISE_PLUS`. If `edition`
  /// is not set, the Cloud SQL API determines the default based on `databaseVersion`: instances with
  /// `databaseVersion` `POSTGRES_16` or later default to `ENTERPRISE_PLUS`, while all others default to
  /// `ENTERPRISE`. Note that `ENTERPRISE_PLUS` supports only predefined `db-perf-optimized-N-*` machine
  /// types (the `N2`/`C4A` series); shared-core and custom tiers such as `db-g1-small`, `db-f1-micro`, and
  /// `db-custom-*` require `edition = "ENTERPRISE"`. Omitting `edition` on a PostgreSQL 16+ instance while
  /// setting a shared-core or custom `tier` therefore fails at create time with
  /// `Invalid Tier (...) for (ENTERPRISE_PLUS) Edition`.
  final pulumi.Input<String?>? edition,

  /// (Computed) The availability type of
  /// the Cloud SQL instance, high availability (REGIONAL) or single zone
  /// (ZONAL). This field always contains the value that is reported by the API (for
  /// read pools, `settings.0.effective_availability_type` may differ from
  /// `settings.0.availability_type`).
  final pulumi.Input<String?>? effectiveAvailabilityType,

  /// Enables [Cloud SQL instance integration with Dataplex](https://cloud.google.com/sql/docs/mysql/dataplex-catalog-integration). MySQL, Postgres and SQL Server instances are supported for this feature. Defaults to `false`.
  final pulumi.Input<bool?>? enableDataplexIntegration,

  /// Enables [Cloud SQL instances to connect to Vertex AI](https://cloud.google.com/sql/docs/postgres/integrate-cloud-sql-with-vertex-ai) and pass requests for real-time predictions and insights. Defaults to `false`.
  final pulumi.Input<bool?>? enableGoogleMlIntegration,

  /// The Microsoft Entra ID configuration for the SQL Server instance.
  final pulumi.Input<DatabaseInstanceSettingsEntraidConfig?>? entraidConfig,

  /// Config used to determine the final backup settings for the instance
  final pulumi.Input<DatabaseInstanceSettingsFinalBackupConfig?>?
  finalBackupConfig,

  /// Configuration of Query Insights.
  final pulumi.Input<DatabaseInstanceSettingsInsightsConfig?>? insightsConfig,
  final pulumi.Input<DatabaseInstanceSettingsIpConfiguration?>? ipConfiguration,
  final pulumi.Input<DatabaseInstanceSettingsLocationPreference?>?
  locationPreference,

  /// Declares a one-hour maintenance window when an Instance can automatically restart to apply updates. The maintenance window is specified in UTC time.
  final pulumi.Input<DatabaseInstanceSettingsMaintenanceWindow?>?
  maintenanceWindow,
  final pulumi.Input<DatabaseInstanceSettingsPasswordValidationPolicy?>?
  passwordValidationPolicy,

  /// Configuration of Performance Capture.
  final pulumi.Input<DatabaseInstanceSettingsPerformanceCaptureConfig?>?
  performanceCaptureConfig,

  /// Pricing plan for this instance, can only be `PER_USE`.
  final pulumi.Input<String?>? pricingPlan,

  /// Configuration of Read Pool Auto Scale.
  final pulumi.Input<DatabaseInstanceSettingsReadPoolAutoScaleConfig?>?
  readPoolAutoScaleConfig,

  /// The acceptable replication lag, in seconds, after which a read replica recreates itself. The lag must persist for at least five minutes before recreation is triggered. This is a replica level field, and must be between `300` (five minutes) and `31536000` (one year).
  final pulumi.Input<int?>? replicationLagMaxSeconds,

  /// When this parameter is set to true, Cloud SQL retains backups of the instance even after the instance is deleted. The `ON_DEMAND` backup will be retained until customer deletes the backup or the project. The `AUTOMATED` backup will be retained based on the backups retention setting.
  final pulumi.Input<bool?>? retainBackupsOnDelete,
  final pulumi.Input<DatabaseInstanceSettingsSqlServerAuditConfig?>?
  sqlServerAuditConfig,

  /// The machine type to use. See [tiers](https://cloud.google.com/sql/docs/admin-api/v1beta4/tiers)
  /// for more details and supported versions. Postgres supports only shared-core machine types,
  /// and custom machine types such as `db-custom-2-13312`. See the [Custom Machine Type Documentation](https://cloud.google.com/compute/docs/instances/creating-instance-with-custom-machine-type#create) to learn about specifying custom machine types. Note that shared-core and custom machine types are valid only under the `ENTERPRISE` edition; PostgreSQL 16+ instances default to `ENTERPRISE_PLUS` when `edition` is unset (see the `edition` argument below).
  required final pulumi.Input<String> tier,

  /// The timeZone to be used by the database engine (supported only for SQL Server), in SQL Server timezone format.
  final pulumi.Input<String?>? timeZone,

  /// A set of key/value user label pairs to assign to the instance.
  final pulumi.Input<Map<String, String>?>? userLabels,

  /// Used to make sure changes to the `settings` block are
  /// atomic.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationPolicy': ?activationPolicy,
      'activeDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsActiveDirectoryConfig,
            Map<String, dynamic>
          >(activeDirectoryConfig, (value) => value.toMap()),
      'advancedMachineFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsAdvancedMachineFeatures,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'autoUpgradeEnabled': ?autoUpgradeEnabled,
      'availabilityType': ?availabilityType,
      'backupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsBackupConfiguration,
            Map<String, dynamic>
          >(backupConfiguration, (value) => value.toMap()),
      'collation': ?collation,
      'connectionPoolConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInstanceSettingsConnectionPoolConfig>,
            List<Map<String, dynamic>>
          >(
            connectionPoolConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseInstanceSettingsConnectionPoolConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectorEnforcement': ?connectorEnforcement,
      'dataApiAccess': ?dataApiAccess,
      'dataCacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsDataCacheConfig,
            Map<String, dynamic>
          >(dataCacheConfig, (value) => value.toMap()),
      'dataDiskProvisionedIops': ?dataDiskProvisionedIops,
      'dataDiskProvisionedThroughput': ?dataDiskProvisionedThroughput,
      'databaseFlags':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInstanceSettingsDatabaseFlag>,
            List<Map<String, dynamic>>
          >(
            databaseFlags,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseInstanceSettingsDatabaseFlag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'denyMaintenancePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsDenyMaintenancePeriod,
            Map<String, dynamic>
          >(denyMaintenancePeriod, (value) => value.toMap()),
      'diskAutoresize': ?diskAutoresize,
      'diskAutoresizeLimit': ?diskAutoresizeLimit,
      'diskSize': ?diskSize,
      'diskType': ?diskType,
      'edition': ?edition,
      'effectiveAvailabilityType': ?effectiveAvailabilityType,
      'enableDataplexIntegration': ?enableDataplexIntegration,
      'enableGoogleMlIntegration': ?enableGoogleMlIntegration,
      'entraidConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsEntraidConfig,
            Map<String, dynamic>
          >(entraidConfig, (value) => value.toMap()),
      'finalBackupConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsFinalBackupConfig,
            Map<String, dynamic>
          >(finalBackupConfig, (value) => value.toMap()),
      'insightsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsInsightsConfig,
            Map<String, dynamic>
          >(insightsConfig, (value) => value.toMap()),
      'ipConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsIpConfiguration,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
      'locationPreference':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsLocationPreference,
            Map<String, dynamic>
          >(locationPreference, (value) => value.toMap()),
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'passwordValidationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsPasswordValidationPolicy,
            Map<String, dynamic>
          >(passwordValidationPolicy, (value) => value.toMap()),
      'performanceCaptureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsPerformanceCaptureConfig,
            Map<String, dynamic>
          >(performanceCaptureConfig, (value) => value.toMap()),
      'pricingPlan': ?pricingPlan,
      'readPoolAutoScaleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsReadPoolAutoScaleConfig,
            Map<String, dynamic>
          >(readPoolAutoScaleConfig, (value) => value.toMap()),
      'replicationLagMaxSeconds': ?replicationLagMaxSeconds,
      'retainBackupsOnDelete': ?retainBackupsOnDelete,
      'sqlServerAuditConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseInstanceSettingsSqlServerAuditConfig,
            Map<String, dynamic>
          >(sqlServerAuditConfig, (value) => value.toMap()),
      'tier': tier,
      'timeZone': ?timeZone,
      'userLabels': ?userLabels,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationPolicy: pulumi.decodeOptionalInput(
        map['activationPolicy'],
        pulumi.decodeString,
      ),
      activeDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['activeDirectoryConfig'],
        DatabaseInstanceSettingsActiveDirectoryConfig.fromMap,
      ),
      advancedMachineFeatures: pulumi.decodeOptionalObjectInput(
        map['advancedMachineFeatures'],
        DatabaseInstanceSettingsAdvancedMachineFeatures.fromMap,
      ),
      autoUpgradeEnabled: pulumi.decodeOptionalInput(
        map['autoUpgradeEnabled'],
        pulumi.decodeBool,
      ),
      availabilityType: pulumi.decodeOptionalInput(
        map['availabilityType'],
        pulumi.decodeString,
      ),
      backupConfiguration: pulumi.decodeOptionalObjectInput(
        map['backupConfiguration'],
        DatabaseInstanceSettingsBackupConfiguration.fromMap,
      ),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      connectionPoolConfigs: pulumi.decodeOptionalInput(
        map['connectionPoolConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseInstanceSettingsConnectionPoolConfig.fromMap,
        ),
      ),
      connectorEnforcement: pulumi.decodeOptionalInput(
        map['connectorEnforcement'],
        pulumi.decodeString,
      ),
      dataApiAccess: pulumi.decodeOptionalInput(
        map['dataApiAccess'],
        pulumi.decodeString,
      ),
      dataCacheConfig: pulumi.decodeOptionalObjectInput(
        map['dataCacheConfig'],
        DatabaseInstanceSettingsDataCacheConfig.fromMap,
      ),
      dataDiskProvisionedIops: pulumi.decodeOptionalInput(
        map['dataDiskProvisionedIops'],
        pulumi.decodeInt,
      ),
      dataDiskProvisionedThroughput: pulumi.decodeOptionalInput(
        map['dataDiskProvisionedThroughput'],
        pulumi.decodeInt,
      ),
      databaseFlags: pulumi.decodeOptionalInput(
        map['databaseFlags'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseInstanceSettingsDatabaseFlag.fromMap,
        ),
      ),
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      denyMaintenancePeriod: pulumi.decodeOptionalObjectInput(
        map['denyMaintenancePeriod'],
        DatabaseInstanceSettingsDenyMaintenancePeriod.fromMap,
      ),
      diskAutoresize: pulumi.decodeOptionalInput(
        map['diskAutoresize'],
        pulumi.decodeBool,
      ),
      diskAutoresizeLimit: pulumi.decodeOptionalInput(
        map['diskAutoresizeLimit'],
        pulumi.decodeInt,
      ),
      diskSize: pulumi.decodeOptionalInput(map['diskSize'], pulumi.decodeInt),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      effectiveAvailabilityType: pulumi.decodeOptionalInput(
        map['effectiveAvailabilityType'],
        pulumi.decodeString,
      ),
      enableDataplexIntegration: pulumi.decodeOptionalInput(
        map['enableDataplexIntegration'],
        pulumi.decodeBool,
      ),
      enableGoogleMlIntegration: pulumi.decodeOptionalInput(
        map['enableGoogleMlIntegration'],
        pulumi.decodeBool,
      ),
      entraidConfig: pulumi.decodeOptionalObjectInput(
        map['entraidConfig'],
        DatabaseInstanceSettingsEntraidConfig.fromMap,
      ),
      finalBackupConfig: pulumi.decodeOptionalObjectInput(
        map['finalBackupConfig'],
        DatabaseInstanceSettingsFinalBackupConfig.fromMap,
      ),
      insightsConfig: pulumi.decodeOptionalObjectInput(
        map['insightsConfig'],
        DatabaseInstanceSettingsInsightsConfig.fromMap,
      ),
      ipConfiguration: pulumi.decodeOptionalObjectInput(
        map['ipConfiguration'],
        DatabaseInstanceSettingsIpConfiguration.fromMap,
      ),
      locationPreference: pulumi.decodeOptionalObjectInput(
        map['locationPreference'],
        DatabaseInstanceSettingsLocationPreference.fromMap,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        DatabaseInstanceSettingsMaintenanceWindow.fromMap,
      ),
      passwordValidationPolicy: pulumi.decodeOptionalObjectInput(
        map['passwordValidationPolicy'],
        DatabaseInstanceSettingsPasswordValidationPolicy.fromMap,
      ),
      performanceCaptureConfig: pulumi.decodeOptionalObjectInput(
        map['performanceCaptureConfig'],
        DatabaseInstanceSettingsPerformanceCaptureConfig.fromMap,
      ),
      pricingPlan: pulumi.decodeOptionalInput(
        map['pricingPlan'],
        pulumi.decodeString,
      ),
      readPoolAutoScaleConfig: pulumi.decodeOptionalObjectInput(
        map['readPoolAutoScaleConfig'],
        DatabaseInstanceSettingsReadPoolAutoScaleConfig.fromMap,
      ),
      replicationLagMaxSeconds: pulumi.decodeOptionalInput(
        map['replicationLagMaxSeconds'],
        pulumi.decodeInt,
      ),
      retainBackupsOnDelete: pulumi.decodeOptionalInput(
        map['retainBackupsOnDelete'],
        pulumi.decodeBool,
      ),
      sqlServerAuditConfig: pulumi.decodeOptionalObjectInput(
        map['sqlServerAuditConfig'],
        DatabaseInstanceSettingsSqlServerAuditConfig.fromMap,
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      userLabels: pulumi.decodeOptionalInput(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
