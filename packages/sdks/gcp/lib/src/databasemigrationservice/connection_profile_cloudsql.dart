// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_cloudsql_settings.dart';

class const ConnectionProfileCloudsql({
  /// (Output)
  /// Output only. The Cloud SQL instance ID that this connection profile is associated with.
  final pulumi.Input<String?>? cloudSqlId,

  /// (Output)
  /// Output only. The Cloud SQL database instance's private IP.
  final pulumi.Input<String?>? privateIp,

  /// (Output)
  /// Output only. The Cloud SQL database instance's public IP.
  final pulumi.Input<String?>? publicIp,

  /// Immutable. Metadata used to create the destination Cloud SQL database.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileCloudsqlSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlId': ?cloudSqlId,
      'privateIp': ?privateIp,
      'publicIp': ?publicIp,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileCloudsqlSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlId: pulumi.decodeOptionalInput(
        map['cloudSqlId'],
        pulumi.decodeString,
      ),
      privateIp: pulumi.decodeOptionalInput(
        map['privateIp'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeOptionalInput(
        map['publicIp'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        ConnectionProfileCloudsqlSettings.fromMap,
      ),
    );
  }
}
