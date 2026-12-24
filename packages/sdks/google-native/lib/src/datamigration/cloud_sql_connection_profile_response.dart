// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_settings_response.dart';

/// Specifies required connection parameters, and, optionally, the parameters required to create a Cloud SQL destination database instance.
class const CloudSqlConnectionProfileResponse({
  /// The Cloud SQL database instance's additional (outgoing) public IP. Used when the Cloud SQL database availability type is REGIONAL (i.e. multiple zones / highly available).
  required final pulumi.Input<String> additionalPublicIp,

  /// The Cloud SQL instance ID that this connection profile is associated with.
  required final pulumi.Input<String> cloudSqlId,

  /// The Cloud SQL database instance's private IP.
  required final pulumi.Input<String> privateIp,

  /// The Cloud SQL database instance's public IP.
  required final pulumi.Input<String> publicIp,

  /// Immutable. Metadata used to create the destination Cloud SQL database.
  required final pulumi.Input<CloudSqlSettingsResponse> settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalPublicIp': additionalPublicIp,
      'cloudSqlId': cloudSqlId,
      'privateIp': privateIp,
      'publicIp': publicIp,
      'settings':
          pulumi.Input.mapInputValue<
            CloudSqlSettingsResponse,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalPublicIp: pulumi.decodeInput(
        map['additionalPublicIp'],
        pulumi.decodeString,
      ),
      cloudSqlId: pulumi.decodeInput(map['cloudSqlId'], pulumi.decodeString),
      privateIp: pulumi.decodeInput(map['privateIp'], pulumi.decodeString),
      publicIp: pulumi.decodeInput(map['publicIp'], pulumi.decodeString),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        CloudSqlSettingsResponse.fromMap,
      ),
    );
  }
}
