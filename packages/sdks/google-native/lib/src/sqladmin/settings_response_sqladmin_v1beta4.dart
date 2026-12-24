// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_machine_features_response_sqladmin_v1beta4.dart';
import 'backup_configuration_response_sqladmin_v1beta4.dart';
import 'data_cache_config_response_sqladmin_v1beta4.dart';
import 'database_flags_response_sqladmin_v1beta4.dart';
import 'deny_maintenance_period_response_sqladmin_v1beta4.dart';
import 'insights_config_response_sqladmin_v1beta4.dart';
import 'ip_configuration_response_sqladmin_v1beta4.dart';
import 'location_preference_response_sqladmin_v1beta4.dart';
import 'maintenance_window_response_sqladmin_v1beta4.dart';
import 'password_validation_policy_response_sqladmin_v1beta4.dart';
import 'sql_active_directory_config_response_sqladmin_v1beta4.dart';
import 'sql_server_audit_config_response_sqladmin_v1beta4.dart';

/// Database instance settings.
class const SettingsResponseSqladminV1beta4({
  /// The activation policy specifies when the instance is activated; it is applicable only when the instance state is RUNNABLE. Valid values: * `ALWAYS`: The instance is on, and remains so even in the absence of connection requests. * `NEVER`: The instance is off; it is not activated, even if a connection request arrives.
  required final pulumi.Input<String> activationPolicy,

  /// Active Directory configuration, relevant only for Cloud SQL for SQL Server.
  required final pulumi.Input<SqlActiveDirectoryConfigResponseSqladminV1beta4>
  activeDirectoryConfig,

  /// Specifies advance machine configuration for the instance relevant only for SQL Server.
  required final pulumi.Input<AdvancedMachineFeaturesResponseSqladminV1beta4>
  advancedMachineFeatures,

  /// The App Engine app IDs that can access this instance. (Deprecated) Applied to First Generation instances only.
  required final pulumi.Input<List<String>> authorizedGaeApplications,

  /// Availability type. Potential values: * `ZONAL`: The instance serves data from only one zone. Outages in that zone affect data accessibility. * `REGIONAL`: The instance can serve data from more than one zone in a region (it is highly available)./ For more information, see [Overview of the High Availability Configuration](https://cloud.google.com/sql/docs/mysql/high-availability).
  required final pulumi.Input<String> availabilityType,

  /// The daily backup configuration for the instance.
  required final pulumi.Input<BackupConfigurationResponseSqladminV1beta4>
  backupConfiguration,

  /// The name of server Instance collation.
  required final pulumi.Input<String> collation,

  /// Specifies if connections must use Cloud SQL connectors. Option values include the following: `NOT_REQUIRED` (Cloud SQL instances can be connected without Cloud SQL Connectors) and `REQUIRED` (Only allow connections that use Cloud SQL Connectors) Note that using REQUIRED disables all existing authorized networks. If this field is not specified when creating a new instance, NOT_REQUIRED is used. If this field is not specified when patching or updating an existing instance, it is left unchanged in the instance.
  required final pulumi.Input<String> connectorEnforcement,

  /// Configuration specific to read replica instances. Indicates whether database flags for crash-safe replication are enabled. This property was only applicable to First Generation instances.
  required final pulumi.Input<bool> crashSafeReplicationEnabled,

  /// Configuration for data cache.
  required final pulumi.Input<DataCacheConfigResponseSqladminV1beta4>
  dataCacheConfig,

  /// The size of data disk, in GB. The data disk size minimum is 10GB.
  required final pulumi.Input<String> dataDiskSizeGb,

  /// The type of data disk: `PD_SSD` (default) or `PD_HDD`. Not used for First Generation instances.
  required final pulumi.Input<String> dataDiskType,

  /// The database flags passed to the instance at startup.
  required final pulumi.Input<List<DatabaseFlagsResponseSqladminV1beta4>>
  databaseFlags,

  /// Configuration specific to read replica instances. Indicates whether replication is enabled or not. WARNING: Changing this restarts the instance.
  required final pulumi.Input<bool> databaseReplicationEnabled,

  /// Configuration to protect against accidental instance deletion.
  required final pulumi.Input<bool> deletionProtectionEnabled,

  /// Deny maintenance periods
  required final pulumi.Input<
    List<DenyMaintenancePeriodResponseSqladminV1beta4>
  >
  denyMaintenancePeriods,

  /// Optional. The edition of the instance.
  required final pulumi.Input<String> edition,

  /// Insights configuration, for now relevant only for Postgres.
  required final pulumi.Input<InsightsConfigResponseSqladminV1beta4>
  insightsConfig,

  /// The settings for IP Management. This allows to enable or disable the instance IP and manage which external networks can connect to the instance. The IPv4 address cannot be disabled for Second Generation instances.
  required final pulumi.Input<IpConfigurationResponseSqladminV1beta4>
  ipConfiguration,

  /// This is always `sql#settings`.
  required final pulumi.Input<String> kind,

  /// The location preference settings. This allows the instance to be located as near as possible to either an App Engine app or Compute Engine zone for better performance. App Engine co-location was only applicable to First Generation instances.
  required final pulumi.Input<LocationPreferenceResponseSqladminV1beta4>
  locationPreference,

  /// The maintenance window for this instance. This specifies when the instance can be restarted for maintenance purposes.
  required final pulumi.Input<MaintenanceWindowResponseSqladminV1beta4>
  maintenanceWindow,

  /// The local user password validation policy of the instance.
  required final pulumi.Input<PasswordValidationPolicyResponseSqladminV1beta4>
  passwordValidationPolicy,

  /// The pricing plan for this instance. This can be either `PER_USE` or `PACKAGE`. Only `PER_USE` is supported for Second Generation instances.
  required final pulumi.Input<String> pricingPlan,

  /// The type of replication this instance uses. This can be either `ASYNCHRONOUS` or `SYNCHRONOUS`. (Deprecated) This property was only applicable to First Generation instances.
  required final pulumi.Input<String> replicationType,

  /// The version of instance settings. This is a required field for update method to make sure concurrent updates are handled properly. During update, use the most recent settingsVersion value for this instance and do not try to update this value.
  required final pulumi.Input<String> settingsVersion,

  /// SQL Server specific audit configuration.
  required final pulumi.Input<SqlServerAuditConfigResponseSqladminV1beta4>
  sqlServerAuditConfig,

  /// Configuration to increase storage size automatically. The default value is true.
  required final pulumi.Input<bool> storageAutoResize,

  /// The maximum size to which storage capacity can be automatically increased. The default value is 0, which specifies that there is no limit.
  required final pulumi.Input<String> storageAutoResizeLimit,

  /// The tier (or machine type) for this instance, for example `db-custom-1-3840`. WARNING: Changing this restarts the instance.
  required final pulumi.Input<String> tier,

  /// Server timezone, relevant only for Cloud SQL for SQL Server.
  required final pulumi.Input<String> timeZone,

  /// User-provided labels, represented as a dictionary where each label is a single key value pair.
  required final pulumi.Input<Map<String, String>> userLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationPolicy': activationPolicy,
      'activeDirectoryConfig':
          pulumi.Input.mapInputValue<
            SqlActiveDirectoryConfigResponseSqladminV1beta4,
            Map<String, dynamic>
          >(activeDirectoryConfig, (value) => value.toMap()),
      'advancedMachineFeatures':
          pulumi.Input.mapInputValue<
            AdvancedMachineFeaturesResponseSqladminV1beta4,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'authorizedGaeApplications': authorizedGaeApplications,
      'availabilityType': availabilityType,
      'backupConfiguration':
          pulumi.Input.mapInputValue<
            BackupConfigurationResponseSqladminV1beta4,
            Map<String, dynamic>
          >(backupConfiguration, (value) => value.toMap()),
      'collation': collation,
      'connectorEnforcement': connectorEnforcement,
      'crashSafeReplicationEnabled': crashSafeReplicationEnabled,
      'dataCacheConfig':
          pulumi.Input.mapInputValue<
            DataCacheConfigResponseSqladminV1beta4,
            Map<String, dynamic>
          >(dataCacheConfig, (value) => value.toMap()),
      'dataDiskSizeGb': dataDiskSizeGb,
      'dataDiskType': dataDiskType,
      'databaseFlags':
          pulumi.Input.mapInputValue<
            List<DatabaseFlagsResponseSqladminV1beta4>,
            List<Map<String, dynamic>>
          >(
            databaseFlags,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseFlagsResponseSqladminV1beta4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'databaseReplicationEnabled': databaseReplicationEnabled,
      'deletionProtectionEnabled': deletionProtectionEnabled,
      'denyMaintenancePeriods':
          pulumi.Input.mapInputValue<
            List<DenyMaintenancePeriodResponseSqladminV1beta4>,
            List<Map<String, dynamic>>
          >(
            denyMaintenancePeriods,
            (value) =>
                pulumi.Input.encodeList<
                  DenyMaintenancePeriodResponseSqladminV1beta4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'edition': edition,
      'insightsConfig':
          pulumi.Input.mapInputValue<
            InsightsConfigResponseSqladminV1beta4,
            Map<String, dynamic>
          >(insightsConfig, (value) => value.toMap()),
      'ipConfiguration':
          pulumi.Input.mapInputValue<
            IpConfigurationResponseSqladminV1beta4,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
      'kind': kind,
      'locationPreference':
          pulumi.Input.mapInputValue<
            LocationPreferenceResponseSqladminV1beta4,
            Map<String, dynamic>
          >(locationPreference, (value) => value.toMap()),
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            MaintenanceWindowResponseSqladminV1beta4,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'passwordValidationPolicy':
          pulumi.Input.mapInputValue<
            PasswordValidationPolicyResponseSqladminV1beta4,
            Map<String, dynamic>
          >(passwordValidationPolicy, (value) => value.toMap()),
      'pricingPlan': pricingPlan,
      'replicationType': replicationType,
      'settingsVersion': settingsVersion,
      'sqlServerAuditConfig':
          pulumi.Input.mapInputValue<
            SqlServerAuditConfigResponseSqladminV1beta4,
            Map<String, dynamic>
          >(sqlServerAuditConfig, (value) => value.toMap()),
      'storageAutoResize': storageAutoResize,
      'storageAutoResizeLimit': storageAutoResizeLimit,
      'tier': tier,
      'timeZone': timeZone,
      'userLabels': userLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationPolicy: pulumi.decodeInput(
        map['activationPolicy'],
        pulumi.decodeString,
      ),
      activeDirectoryConfig: pulumi.decodeObjectInput(
        map['activeDirectoryConfig'],
        SqlActiveDirectoryConfigResponseSqladminV1beta4.fromMap,
      ),
      advancedMachineFeatures: pulumi.decodeObjectInput(
        map['advancedMachineFeatures'],
        AdvancedMachineFeaturesResponseSqladminV1beta4.fromMap,
      ),
      authorizedGaeApplications: pulumi.decodeInput(
        map['authorizedGaeApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityType: pulumi.decodeInput(
        map['availabilityType'],
        pulumi.decodeString,
      ),
      backupConfiguration: pulumi.decodeObjectInput(
        map['backupConfiguration'],
        BackupConfigurationResponseSqladminV1beta4.fromMap,
      ),
      collation: pulumi.decodeInput(map['collation'], pulumi.decodeString),
      connectorEnforcement: pulumi.decodeInput(
        map['connectorEnforcement'],
        pulumi.decodeString,
      ),
      crashSafeReplicationEnabled: pulumi.decodeInput(
        map['crashSafeReplicationEnabled'],
        pulumi.decodeBool,
      ),
      dataCacheConfig: pulumi.decodeObjectInput(
        map['dataCacheConfig'],
        DataCacheConfigResponseSqladminV1beta4.fromMap,
      ),
      dataDiskSizeGb: pulumi.decodeInput(
        map['dataDiskSizeGb'],
        pulumi.decodeString,
      ),
      dataDiskType: pulumi.decodeInput(
        map['dataDiskType'],
        pulumi.decodeString,
      ),
      databaseFlags: pulumi.decodeInput(
        map['databaseFlags'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseFlagsResponseSqladminV1beta4.fromMap,
        ),
      ),
      databaseReplicationEnabled: pulumi.decodeInput(
        map['databaseReplicationEnabled'],
        pulumi.decodeBool,
      ),
      deletionProtectionEnabled: pulumi.decodeInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      denyMaintenancePeriods: pulumi.decodeInput(
        map['denyMaintenancePeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          DenyMaintenancePeriodResponseSqladminV1beta4.fromMap,
        ),
      ),
      edition: pulumi.decodeInput(map['edition'], pulumi.decodeString),
      insightsConfig: pulumi.decodeObjectInput(
        map['insightsConfig'],
        InsightsConfigResponseSqladminV1beta4.fromMap,
      ),
      ipConfiguration: pulumi.decodeObjectInput(
        map['ipConfiguration'],
        IpConfigurationResponseSqladminV1beta4.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      locationPreference: pulumi.decodeObjectInput(
        map['locationPreference'],
        LocationPreferenceResponseSqladminV1beta4.fromMap,
      ),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindowResponseSqladminV1beta4.fromMap,
      ),
      passwordValidationPolicy: pulumi.decodeObjectInput(
        map['passwordValidationPolicy'],
        PasswordValidationPolicyResponseSqladminV1beta4.fromMap,
      ),
      pricingPlan: pulumi.decodeInput(map['pricingPlan'], pulumi.decodeString),
      replicationType: pulumi.decodeInput(
        map['replicationType'],
        pulumi.decodeString,
      ),
      settingsVersion: pulumi.decodeInput(
        map['settingsVersion'],
        pulumi.decodeString,
      ),
      sqlServerAuditConfig: pulumi.decodeObjectInput(
        map['sqlServerAuditConfig'],
        SqlServerAuditConfigResponseSqladminV1beta4.fromMap,
      ),
      storageAutoResize: pulumi.decodeInput(
        map['storageAutoResize'],
        pulumi.decodeBool,
      ),
      storageAutoResizeLimit: pulumi.decodeInput(
        map['storageAutoResizeLimit'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      userLabels: pulumi.decodeInput(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
