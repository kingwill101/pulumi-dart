// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_ip_config_response_datamigration_v1beta1.dart';

/// Settings for creating a Cloud SQL database instance.
class const CloudSqlSettingsResponseDatamigrationV1beta1({
  /// The activation policy specifies when the instance is activated; it is applicable only when the instance state is 'RUNNABLE'. Valid values: 'ALWAYS': The instance is on, and remains so even in the absence of connection requests. `NEVER`: The instance is off; it is not activated, even if a connection request arrives.
  required final pulumi.Input<String> activationPolicy,

  /// [default: ON] If you enable this setting, Cloud SQL checks your available storage every 30 seconds. If the available storage falls below a threshold size, Cloud SQL automatically adds additional storage capacity. If the available storage repeatedly falls below the threshold size, Cloud SQL continues to add storage until it reaches the maximum of 30 TB.
  required final pulumi.Input<bool> autoStorageIncrease,

  /// The storage capacity available to the database, in GB. The minimum (and default) size is 10GB.
  required final pulumi.Input<String> dataDiskSizeGb,

  /// The type of storage: `PD_SSD` (default) or `PD_HDD`.
  required final pulumi.Input<String> dataDiskType,

  /// The database flags passed to the Cloud SQL instance at startup. An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  required final pulumi.Input<Map<String, String>> databaseFlags,

  /// The database engine type and version.
  required final pulumi.Input<String> databaseVersion,

  /// The settings for IP Management. This allows to enable or disable the instance IP and manage which external networks can connect to the instance. The IPv4 address cannot be disabled.
  required final pulumi.Input<SqlIpConfigResponseDatamigrationV1beta1> ipConfig,

  /// Input only. Initial root password.
  required final pulumi.Input<String> rootPassword,

  /// Indicates If this connection profile root password is stored.
  required final pulumi.Input<bool> rootPasswordSet,

  /// The Database Migration Service source connection profile ID, in the format: `projects/my_project_name/locations/us-central1/connectionProfiles/connection_profile_ID`
  required final pulumi.Input<String> sourceId,

  /// The maximum size to which storage capacity can be automatically increased. The default value is 0, which specifies that there is no limit.
  required final pulumi.Input<String> storageAutoResizeLimit,

  /// The tier (or machine type) for this instance, for example: `db-n1-standard-1` (MySQL instances). For more information, see [Cloud SQL Instance Settings](https://cloud.google.com/sql/docs/mysql/instance-settings).
  required final pulumi.Input<String> tier,

  /// The resource labels for a Cloud SQL instance to use to annotate any related underlying resources such as Compute Engine VMs. An object containing a list of "key": "value" pairs. Example: `{ "name": "wrench", "mass": "18kg", "count": "3" }`.
  required final pulumi.Input<Map<String, String>> userLabels,

  /// The Google Cloud Platform zone where your Cloud SQL database instance is located.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationPolicy': activationPolicy,
      'autoStorageIncrease': autoStorageIncrease,
      'dataDiskSizeGb': dataDiskSizeGb,
      'dataDiskType': dataDiskType,
      'databaseFlags': databaseFlags,
      'databaseVersion': databaseVersion,
      'ipConfig':
          pulumi.Input.mapInputValue<
            SqlIpConfigResponseDatamigrationV1beta1,
            Map<String, dynamic>
          >(ipConfig, (value) => value.toMap()),
      'rootPassword': rootPassword,
      'rootPasswordSet': rootPasswordSet,
      'sourceId': sourceId,
      'storageAutoResizeLimit': storageAutoResizeLimit,
      'tier': tier,
      'userLabels': userLabels,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationPolicy: pulumi.decodeInput(
        map['activationPolicy'],
        pulumi.decodeString,
      ),
      autoStorageIncrease: pulumi.decodeInput(
        map['autoStorageIncrease'],
        pulumi.decodeBool,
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
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      databaseVersion: pulumi.decodeInput(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      ipConfig: pulumi.decodeObjectInput(
        map['ipConfig'],
        SqlIpConfigResponseDatamigrationV1beta1.fromMap,
      ),
      rootPassword: pulumi.decodeInput(
        map['rootPassword'],
        pulumi.decodeString,
      ),
      rootPasswordSet: pulumi.decodeInput(
        map['rootPasswordSet'],
        pulumi.decodeBool,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      storageAutoResizeLimit: pulumi.decodeInput(
        map['storageAutoResizeLimit'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
      userLabels: pulumi.decodeInput(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
