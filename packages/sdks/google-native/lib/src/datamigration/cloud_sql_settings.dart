// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_settings_activation_policy.dart';
import 'cloud_sql_settings_availability_type.dart';
import 'cloud_sql_settings_data_disk_type.dart';
import 'cloud_sql_settings_database_version.dart';
import 'cloud_sql_settings_edition.dart';
import 'data_cache_config.dart';
import 'sql_ip_config.dart';

/// Settings for creating a Cloud SQL database instance.
class const CloudSqlSettings({
  /// The activation policy specifies when the instance is activated; it is applicable only when the instance state is 'RUNNABLE'. Valid values: 'ALWAYS': The instance is on, and remains so even in the absence of connection requests. `NEVER`: The instance is off; it is not activated, even if a connection request arrives.
  final pulumi.Input<CloudSqlSettingsActivationPolicy?>? activationPolicy,

  /// [default: ON] If you enable this setting, Cloud SQL checks your available storage every 30 seconds. If the available storage falls below a threshold size, Cloud SQL automatically adds additional storage capacity. If the available storage repeatedly falls below the threshold size, Cloud SQL continues to add storage until it reaches the maximum of 30 TB.
  final pulumi.Input<bool?>? autoStorageIncrease,

  /// Optional. Availability type. Potential values: * `ZONAL`: The instance serves data from only one zone. Outages in that zone affect data availability. * `REGIONAL`: The instance can serve data from more than one zone in a region (it is highly available).
  final pulumi.Input<CloudSqlSettingsAvailabilityType?>? availabilityType,

  /// The KMS key name used for the csql instance.
  final pulumi.Input<String?>? cmekKeyName,

  /// The Cloud SQL default instance level collation.
  final pulumi.Input<String?>? collation,

  /// Optional. Data cache is an optional feature available for Cloud SQL for MySQL Enterprise Plus edition only. For more information on data cache, see [Data cache overview](https://cloud.google.com/sql/help/mysql-data-cache) in Cloud SQL documentation.
  final pulumi.Input<DataCacheConfig?>? dataCacheConfig,

  /// The storage capacity available to the database, in GB. The minimum (and default) size is 10GB.
  final pulumi.Input<String?>? dataDiskSizeGb,

  /// The type of storage: `PD_SSD` (default) or `PD_HDD`.
  final pulumi.Input<CloudSqlSettingsDataDiskType?>? dataDiskType,

  /// The database flags passed to the Cloud SQL instance at startup. An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? databaseFlags,

  /// The database engine type and version.
  final pulumi.Input<CloudSqlSettingsDatabaseVersion?>? databaseVersion,

  /// Optional. The edition of the given Cloud SQL instance.
  final pulumi.Input<CloudSqlSettingsEdition?>? edition,

  /// The settings for IP Management. This allows to enable or disable the instance IP and manage which external networks can connect to the instance. The IPv4 address cannot be disabled.
  final pulumi.Input<SqlIpConfig?>? ipConfig,

  /// Input only. Initial root password.
  final pulumi.Input<String?>? rootPassword,

  /// Optional. The Google Cloud Platform zone where the failover Cloud SQL database instance is located. Used when the Cloud SQL database availability type is REGIONAL (i.e. multiple zones / highly available).
  final pulumi.Input<String?>? secondaryZone,

  /// The Database Migration Service source connection profile ID, in the format: `projects/my_project_name/locations/us-central1/connectionProfiles/connection_profile_ID`
  final pulumi.Input<String?>? sourceId,

  /// The maximum size to which storage capacity can be automatically increased. The default value is 0, which specifies that there is no limit.
  final pulumi.Input<String?>? storageAutoResizeLimit,

  /// The tier (or machine type) for this instance, for example: `db-n1-standard-1` (MySQL instances) or `db-custom-1-3840` (PostgreSQL instances). For more information, see [Cloud SQL Instance Settings](https://cloud.google.com/sql/docs/mysql/instance-settings).
  final pulumi.Input<String?>? tier,

  /// The resource labels for a Cloud SQL instance to use to annotate any related underlying resources such as Compute Engine VMs. An object containing a list of "key": "value" pairs. Example: `{ "name": "wrench", "mass": "18kg", "count": "3" }`.
  final pulumi.Input<Map<String, String>?>? userLabels,

  /// The Google Cloud Platform zone where your Cloud SQL database instance is located.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CloudSqlSettingsActivationPolicy,
            String
          >(activationPolicy, (value) => value.wireValue),
      'autoStorageIncrease': ?autoStorageIncrease,
      'availabilityType':
          ?pulumi.Input.mapOptionalInputValue<
            CloudSqlSettingsAvailabilityType,
            String
          >(availabilityType, (value) => value.wireValue),
      'cmekKeyName': ?cmekKeyName,
      'collation': ?collation,
      'dataCacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataCacheConfig,
            Map<String, dynamic>
          >(dataCacheConfig, (value) => value.toMap()),
      'dataDiskSizeGb': ?dataDiskSizeGb,
      'dataDiskType':
          ?pulumi.Input.mapOptionalInputValue<
            CloudSqlSettingsDataDiskType,
            String
          >(dataDiskType, (value) => value.wireValue),
      'databaseFlags': ?databaseFlags,
      'databaseVersion':
          ?pulumi.Input.mapOptionalInputValue<
            CloudSqlSettingsDatabaseVersion,
            String
          >(databaseVersion, (value) => value.wireValue),
      'edition':
          ?pulumi.Input.mapOptionalInputValue<CloudSqlSettingsEdition, String>(
            edition,
            (value) => value.wireValue,
          ),
      'ipConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SqlIpConfig,
            Map<String, dynamic>
          >(ipConfig, (value) => value.toMap()),
      'rootPassword': ?rootPassword,
      'secondaryZone': ?secondaryZone,
      'sourceId': ?sourceId,
      'storageAutoResizeLimit': ?storageAutoResizeLimit,
      'tier': ?tier,
      'userLabels': ?userLabels,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationPolicy: pulumi.decodeEnumOptionalInput(
        map['activationPolicy'],
        CloudSqlSettingsActivationPolicy.fromValue,
      ),
      autoStorageIncrease: pulumi.decodeOptionalInput(
        map['autoStorageIncrease'],
        pulumi.decodeBool,
      ),
      availabilityType: pulumi.decodeEnumOptionalInput(
        map['availabilityType'],
        CloudSqlSettingsAvailabilityType.fromValue,
      ),
      cmekKeyName: pulumi.decodeOptionalInput(
        map['cmekKeyName'],
        pulumi.decodeString,
      ),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      dataCacheConfig: pulumi.decodeOptionalObjectInput(
        map['dataCacheConfig'],
        DataCacheConfig.fromMap,
      ),
      dataDiskSizeGb: pulumi.decodeOptionalInput(
        map['dataDiskSizeGb'],
        pulumi.decodeString,
      ),
      dataDiskType: pulumi.decodeEnumOptionalInput(
        map['dataDiskType'],
        CloudSqlSettingsDataDiskType.fromValue,
      ),
      databaseFlags: pulumi.decodeOptionalInput(
        map['databaseFlags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      databaseVersion: pulumi.decodeEnumOptionalInput(
        map['databaseVersion'],
        CloudSqlSettingsDatabaseVersion.fromValue,
      ),
      edition: pulumi.decodeEnumOptionalInput(
        map['edition'],
        CloudSqlSettingsEdition.fromValue,
      ),
      ipConfig: pulumi.decodeOptionalObjectInput(
        map['ipConfig'],
        SqlIpConfig.fromMap,
      ),
      rootPassword: pulumi.decodeOptionalInput(
        map['rootPassword'],
        pulumi.decodeString,
      ),
      secondaryZone: pulumi.decodeOptionalInput(
        map['secondaryZone'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeOptionalInput(
        map['sourceId'],
        pulumi.decodeString,
      ),
      storageAutoResizeLimit: pulumi.decodeOptionalInput(
        map['storageAutoResizeLimit'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      userLabels: pulumi.decodeOptionalInput(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
