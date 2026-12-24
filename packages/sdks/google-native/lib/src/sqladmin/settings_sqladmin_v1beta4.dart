// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_machine_features_sqladmin_v1beta4.dart';
import 'backup_configuration_sqladmin_v1beta4.dart';
import 'data_cache_config_sqladmin_v1beta4.dart';
import 'database_flags_sqladmin_v1beta4.dart';
import 'deny_maintenance_period_sqladmin_v1beta4.dart';
import 'insights_config_sqladmin_v1beta4.dart';
import 'ip_configuration_sqladmin_v1beta4.dart';
import 'location_preference_sqladmin_v1beta4.dart';
import 'maintenance_window_sqladmin_v1beta4.dart';
import 'password_validation_policy_sqladmin_v1beta4.dart';
import 'settings_activation_policy_sqladmin_v1beta4.dart';
import 'settings_availability_type_sqladmin_v1beta4.dart';
import 'settings_connector_enforcement_sqladmin_v1beta4.dart';
import 'settings_data_disk_type_sqladmin_v1beta4.dart';
import 'settings_edition_sqladmin_v1beta4.dart';
import 'settings_pricing_plan_sqladmin_v1beta4.dart';
import 'settings_replication_type_sqladmin_v1beta4.dart';
import 'sql_active_directory_config_sqladmin_v1beta4.dart';
import 'sql_server_audit_config_sqladmin_v1beta4.dart';

/// Database instance settings.
class const SettingsSqladminV1beta4({
  /// The activation policy specifies when the instance is activated; it is applicable only when the instance state is RUNNABLE. Valid values: * `ALWAYS`: The instance is on, and remains so even in the absence of connection requests. * `NEVER`: The instance is off; it is not activated, even if a connection request arrives.
  final pulumi.Input<SettingsActivationPolicySqladminV1beta4?>?
  activationPolicy,

  /// Active Directory configuration, relevant only for Cloud SQL for SQL Server.
  final pulumi.Input<SqlActiveDirectoryConfigSqladminV1beta4?>?
  activeDirectoryConfig,

  /// Specifies advance machine configuration for the instance relevant only for SQL Server.
  final pulumi.Input<AdvancedMachineFeaturesSqladminV1beta4?>?
  advancedMachineFeatures,

  /// The App Engine app IDs that can access this instance. (Deprecated) Applied to First Generation instances only.
  final pulumi.Input<List<String>?>? authorizedGaeApplications,

  /// Availability type. Potential values: * `ZONAL`: The instance serves data from only one zone. Outages in that zone affect data accessibility. * `REGIONAL`: The instance can serve data from more than one zone in a region (it is highly available)./ For more information, see [Overview of the High Availability Configuration](https://cloud.google.com/sql/docs/mysql/high-availability).
  final pulumi.Input<SettingsAvailabilityTypeSqladminV1beta4?>?
  availabilityType,

  /// The daily backup configuration for the instance.
  final pulumi.Input<BackupConfigurationSqladminV1beta4?>? backupConfiguration,

  /// The name of server Instance collation.
  final pulumi.Input<String?>? collation,

  /// Specifies if connections must use Cloud SQL connectors. Option values include the following: `NOT_REQUIRED` (Cloud SQL instances can be connected without Cloud SQL Connectors) and `REQUIRED` (Only allow connections that use Cloud SQL Connectors) Note that using REQUIRED disables all existing authorized networks. If this field is not specified when creating a new instance, NOT_REQUIRED is used. If this field is not specified when patching or updating an existing instance, it is left unchanged in the instance.
  final pulumi.Input<SettingsConnectorEnforcementSqladminV1beta4?>?
  connectorEnforcement,

  /// Configuration specific to read replica instances. Indicates whether database flags for crash-safe replication are enabled. This property was only applicable to First Generation instances.
  final pulumi.Input<bool?>? crashSafeReplicationEnabled,

  /// Configuration for data cache.
  final pulumi.Input<DataCacheConfigSqladminV1beta4?>? dataCacheConfig,

  /// The size of data disk, in GB. The data disk size minimum is 10GB.
  final pulumi.Input<String?>? dataDiskSizeGb,

  /// The type of data disk: `PD_SSD` (default) or `PD_HDD`. Not used for First Generation instances.
  final pulumi.Input<SettingsDataDiskTypeSqladminV1beta4?>? dataDiskType,

  /// The database flags passed to the instance at startup.
  final pulumi.Input<List<DatabaseFlagsSqladminV1beta4>?>? databaseFlags,

  /// Configuration specific to read replica instances. Indicates whether replication is enabled or not. WARNING: Changing this restarts the instance.
  final pulumi.Input<bool?>? databaseReplicationEnabled,

  /// Configuration to protect against accidental instance deletion.
  final pulumi.Input<bool?>? deletionProtectionEnabled,

  /// Deny maintenance periods
  final pulumi.Input<List<DenyMaintenancePeriodSqladminV1beta4>?>?
  denyMaintenancePeriods,

  /// Optional. The edition of the instance.
  final pulumi.Input<SettingsEditionSqladminV1beta4?>? edition,

  /// Insights configuration, for now relevant only for Postgres.
  final pulumi.Input<InsightsConfigSqladminV1beta4?>? insightsConfig,

  /// The settings for IP Management. This allows to enable or disable the instance IP and manage which external networks can connect to the instance. The IPv4 address cannot be disabled for Second Generation instances.
  final pulumi.Input<IpConfigurationSqladminV1beta4?>? ipConfiguration,

  /// This is always `sql#settings`.
  final pulumi.Input<String?>? kind,

  /// The location preference settings. This allows the instance to be located as near as possible to either an App Engine app or Compute Engine zone for better performance. App Engine co-location was only applicable to First Generation instances.
  final pulumi.Input<LocationPreferenceSqladminV1beta4?>? locationPreference,

  /// The maintenance window for this instance. This specifies when the instance can be restarted for maintenance purposes.
  final pulumi.Input<MaintenanceWindowSqladminV1beta4?>? maintenanceWindow,

  /// The local user password validation policy of the instance.
  final pulumi.Input<PasswordValidationPolicySqladminV1beta4?>?
  passwordValidationPolicy,

  /// The pricing plan for this instance. This can be either `PER_USE` or `PACKAGE`. Only `PER_USE` is supported for Second Generation instances.
  final pulumi.Input<SettingsPricingPlanSqladminV1beta4?>? pricingPlan,

  /// The type of replication this instance uses. This can be either `ASYNCHRONOUS` or `SYNCHRONOUS`. (Deprecated) This property was only applicable to First Generation instances.
  final pulumi.Input<SettingsReplicationTypeSqladminV1beta4?>? replicationType,

  /// The version of instance settings. This is a required field for update method to make sure concurrent updates are handled properly. During update, use the most recent settingsVersion value for this instance and do not try to update this value.
  final pulumi.Input<String?>? settingsVersion,

  /// SQL Server specific audit configuration.
  final pulumi.Input<SqlServerAuditConfigSqladminV1beta4?>?
  sqlServerAuditConfig,

  /// Configuration to increase storage size automatically. The default value is true.
  final pulumi.Input<bool?>? storageAutoResize,

  /// The maximum size to which storage capacity can be automatically increased. The default value is 0, which specifies that there is no limit.
  final pulumi.Input<String?>? storageAutoResizeLimit,

  /// The tier (or machine type) for this instance, for example `db-custom-1-3840`. WARNING: Changing this restarts the instance.
  final pulumi.Input<String?>? tier,

  /// Server timezone, relevant only for Cloud SQL for SQL Server.
  final pulumi.Input<String?>? timeZone,

  /// User-provided labels, represented as a dictionary where each label is a single key value pair.
  final pulumi.Input<Map<String, String>?>? userLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsActivationPolicySqladminV1beta4,
            String
          >(activationPolicy, (value) => value.wireValue),
      'activeDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SqlActiveDirectoryConfigSqladminV1beta4,
            Map<String, dynamic>
          >(activeDirectoryConfig, (value) => value.toMap()),
      'advancedMachineFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedMachineFeaturesSqladminV1beta4,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'authorizedGaeApplications': ?authorizedGaeApplications,
      'availabilityType':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsAvailabilityTypeSqladminV1beta4,
            String
          >(availabilityType, (value) => value.wireValue),
      'backupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BackupConfigurationSqladminV1beta4,
            Map<String, dynamic>
          >(backupConfiguration, (value) => value.toMap()),
      'collation': ?collation,
      'connectorEnforcement':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsConnectorEnforcementSqladminV1beta4,
            String
          >(connectorEnforcement, (value) => value.wireValue),
      'crashSafeReplicationEnabled': ?crashSafeReplicationEnabled,
      'dataCacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataCacheConfigSqladminV1beta4,
            Map<String, dynamic>
          >(dataCacheConfig, (value) => value.toMap()),
      'dataDiskSizeGb': ?dataDiskSizeGb,
      'dataDiskType':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsDataDiskTypeSqladminV1beta4,
            String
          >(dataDiskType, (value) => value.wireValue),
      'databaseFlags':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseFlagsSqladminV1beta4>,
            List<Map<String, dynamic>>
          >(
            databaseFlags,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseFlagsSqladminV1beta4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'databaseReplicationEnabled': ?databaseReplicationEnabled,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'denyMaintenancePeriods':
          ?pulumi.Input.mapOptionalInputValue<
            List<DenyMaintenancePeriodSqladminV1beta4>,
            List<Map<String, dynamic>>
          >(
            denyMaintenancePeriods,
            (value) =>
                pulumi.Input.encodeList<
                  DenyMaintenancePeriodSqladminV1beta4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'edition':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsEditionSqladminV1beta4,
            String
          >(edition, (value) => value.wireValue),
      'insightsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsConfigSqladminV1beta4,
            Map<String, dynamic>
          >(insightsConfig, (value) => value.toMap()),
      'ipConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IpConfigurationSqladminV1beta4,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
      'kind': ?kind,
      'locationPreference':
          ?pulumi.Input.mapOptionalInputValue<
            LocationPreferenceSqladminV1beta4,
            Map<String, dynamic>
          >(locationPreference, (value) => value.toMap()),
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindowSqladminV1beta4,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'passwordValidationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PasswordValidationPolicySqladminV1beta4,
            Map<String, dynamic>
          >(passwordValidationPolicy, (value) => value.toMap()),
      'pricingPlan':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsPricingPlanSqladminV1beta4,
            String
          >(pricingPlan, (value) => value.wireValue),
      'replicationType':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsReplicationTypeSqladminV1beta4,
            String
          >(replicationType, (value) => value.wireValue),
      'settingsVersion': ?settingsVersion,
      'sqlServerAuditConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerAuditConfigSqladminV1beta4,
            Map<String, dynamic>
          >(sqlServerAuditConfig, (value) => value.toMap()),
      'storageAutoResize': ?storageAutoResize,
      'storageAutoResizeLimit': ?storageAutoResizeLimit,
      'tier': ?tier,
      'timeZone': ?timeZone,
      'userLabels': ?userLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationPolicy: pulumi.decodeEnumOptionalInput(
        map['activationPolicy'],
        SettingsActivationPolicySqladminV1beta4.fromValue,
      ),
      activeDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['activeDirectoryConfig'],
        SqlActiveDirectoryConfigSqladminV1beta4.fromMap,
      ),
      advancedMachineFeatures: pulumi.decodeOptionalObjectInput(
        map['advancedMachineFeatures'],
        AdvancedMachineFeaturesSqladminV1beta4.fromMap,
      ),
      authorizedGaeApplications: pulumi.decodeOptionalInput(
        map['authorizedGaeApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityType: pulumi.decodeEnumOptionalInput(
        map['availabilityType'],
        SettingsAvailabilityTypeSqladminV1beta4.fromValue,
      ),
      backupConfiguration: pulumi.decodeOptionalObjectInput(
        map['backupConfiguration'],
        BackupConfigurationSqladminV1beta4.fromMap,
      ),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      connectorEnforcement: pulumi.decodeEnumOptionalInput(
        map['connectorEnforcement'],
        SettingsConnectorEnforcementSqladminV1beta4.fromValue,
      ),
      crashSafeReplicationEnabled: pulumi.decodeOptionalInput(
        map['crashSafeReplicationEnabled'],
        pulumi.decodeBool,
      ),
      dataCacheConfig: pulumi.decodeOptionalObjectInput(
        map['dataCacheConfig'],
        DataCacheConfigSqladminV1beta4.fromMap,
      ),
      dataDiskSizeGb: pulumi.decodeOptionalInput(
        map['dataDiskSizeGb'],
        pulumi.decodeString,
      ),
      dataDiskType: pulumi.decodeEnumOptionalInput(
        map['dataDiskType'],
        SettingsDataDiskTypeSqladminV1beta4.fromValue,
      ),
      databaseFlags: pulumi.decodeOptionalInput(
        map['databaseFlags'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseFlagsSqladminV1beta4.fromMap,
        ),
      ),
      databaseReplicationEnabled: pulumi.decodeOptionalInput(
        map['databaseReplicationEnabled'],
        pulumi.decodeBool,
      ),
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      denyMaintenancePeriods: pulumi.decodeOptionalInput(
        map['denyMaintenancePeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          DenyMaintenancePeriodSqladminV1beta4.fromMap,
        ),
      ),
      edition: pulumi.decodeEnumOptionalInput(
        map['edition'],
        SettingsEditionSqladminV1beta4.fromValue,
      ),
      insightsConfig: pulumi.decodeOptionalObjectInput(
        map['insightsConfig'],
        InsightsConfigSqladminV1beta4.fromMap,
      ),
      ipConfiguration: pulumi.decodeOptionalObjectInput(
        map['ipConfiguration'],
        IpConfigurationSqladminV1beta4.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      locationPreference: pulumi.decodeOptionalObjectInput(
        map['locationPreference'],
        LocationPreferenceSqladminV1beta4.fromMap,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindowSqladminV1beta4.fromMap,
      ),
      passwordValidationPolicy: pulumi.decodeOptionalObjectInput(
        map['passwordValidationPolicy'],
        PasswordValidationPolicySqladminV1beta4.fromMap,
      ),
      pricingPlan: pulumi.decodeEnumOptionalInput(
        map['pricingPlan'],
        SettingsPricingPlanSqladminV1beta4.fromValue,
      ),
      replicationType: pulumi.decodeEnumOptionalInput(
        map['replicationType'],
        SettingsReplicationTypeSqladminV1beta4.fromValue,
      ),
      settingsVersion: pulumi.decodeOptionalInput(
        map['settingsVersion'],
        pulumi.decodeString,
      ),
      sqlServerAuditConfig: pulumi.decodeOptionalObjectInput(
        map['sqlServerAuditConfig'],
        SqlServerAuditConfigSqladminV1beta4.fromMap,
      ),
      storageAutoResize: pulumi.decodeOptionalInput(
        map['storageAutoResize'],
        pulumi.decodeBool,
      ),
      storageAutoResizeLimit: pulumi.decodeOptionalInput(
        map['storageAutoResizeLimit'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      userLabels: pulumi.decodeOptionalInput(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
