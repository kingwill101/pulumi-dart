// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_connection_profile_response_datamigration_v1beta1.dart';
import 'my_sql_connection_profile_response_datamigration_v1beta1.dart';
import 'status_response_datamigration_v1beta1.dart';

/// Result data returned by getConnectionProfile.
class const GetConnectionProfileDatamigrationV1beta1Result({
  /// A CloudSQL database connection profile.
  final CloudSqlConnectionProfileResponseDatamigrationV1beta1? cloudsql,

  /// The timestamp when the resource was created. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final String? createTime,

  /// The connection profile display name.
  final String? displayName,

  /// The error details in case of state FAILED.
  final StatusResponseDatamigrationV1beta1? error,

  /// The resource labels for connection profile to use to annotate any related underlying resources such as Compute Engine VMs. An object containing a list of "key": "value" pairs. Example: `{ "name": "wrench", "mass": "1.3kg", "count": "3" }`.
  final Map<String, String>? labels,

  /// A MySQL database connection profile.
  final MySqlConnectionProfileResponseDatamigrationV1beta1? mysql,

  /// The name of this connection profile resource in the form of projects/{project}/locations/{location}/connectionProfiles/{connectionProfile}.
  final String? name,

  /// The database provider.
  final String? provider,

  /// The current connection profile state (e.g. DRAFT, READY, or FAILED).
  final String? state,

  /// The timestamp when the resource was last updated. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudsql': ?cloudsql?.toMap(),
      'createTime': ?createTime,
      'displayName': ?displayName,
      'error': ?error?.toMap(),
      'labels': ?labels,
      'mysql': ?mysql?.toMap(),
      'name': ?name,
      'provider': ?provider,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudsql: pulumi.decodeNullableObject(
        map['cloudsql'],
        CloudSqlConnectionProfileResponseDatamigrationV1beta1.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        StatusResponseDatamigrationV1beta1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mysql: pulumi.decodeNullableObject(
        map['mysql'],
        MySqlConnectionProfileResponseDatamigrationV1beta1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provider: pulumi.decodeOptional(map['provider'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
