// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_settings_response_datamigration_v1beta1.dart';

/// Specifies required connection parameters, and, optionally, the parameters required to create a Cloud SQL destination database instance.
class const CloudSqlConnectionProfileResponseDatamigrationV1beta1({
  /// The Cloud SQL instance ID that this connection profile is associated with.
  required final pulumi.Input<String> cloudSqlId,

  /// The Cloud SQL database instance's private IP.
  required final pulumi.Input<String> privateIp,

  /// The Cloud SQL database instance's public IP.
  required final pulumi.Input<String> publicIp,

  /// Immutable. Metadata used to create the destination Cloud SQL database.
  required final pulumi.Input<CloudSqlSettingsResponseDatamigrationV1beta1>
  settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlId': cloudSqlId,
      'privateIp': privateIp,
      'publicIp': publicIp,
      'settings':
          pulumi.Input.mapInputValue<
            CloudSqlSettingsResponseDatamigrationV1beta1,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlId: pulumi.decodeInput(map['cloudSqlId'], pulumi.decodeString),
      privateIp: pulumi.decodeInput(map['privateIp'], pulumi.decodeString),
      publicIp: pulumi.decodeInput(map['publicIp'], pulumi.decodeString),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        CloudSqlSettingsResponseDatamigrationV1beta1.fromMap,
      ),
    );
  }
}
