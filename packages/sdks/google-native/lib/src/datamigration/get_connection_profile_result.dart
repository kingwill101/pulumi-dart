// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alloy_db_connection_profile_response.dart';
import 'cloud_sql_connection_profile_response.dart';
import 'my_sql_connection_profile_response.dart';
import 'oracle_connection_profile_response.dart';
import 'postgre_sql_connection_profile_response.dart';
import 'status_response.dart';

/// Result data returned by getConnectionProfile.
class const GetConnectionProfileResult({
  /// An AlloyDB cluster connection profile.
  final AlloyDbConnectionProfileResponse? alloydb,

  /// A CloudSQL database connection profile.
  final CloudSqlConnectionProfileResponse? cloudsql,

  /// The timestamp when the resource was created. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final String? createTime,

  /// The connection profile display name.
  final String? displayName,

  /// The error details in case of state FAILED.
  final StatusResponse? error,

  /// The resource labels for connection profile to use to annotate any related underlying resources such as Compute Engine VMs. An object containing a list of "key": "value" pairs. Example: `{ "name": "wrench", "mass": "1.3kg", "count": "3" }`.
  final Map<String, String>? labels,

  /// A MySQL database connection profile.
  final MySqlConnectionProfileResponse? mysql,

  /// The name of this connection profile resource in the form of projects/{project}/locations/{location}/connectionProfiles/{connectionProfile}.
  final String? name,

  /// An Oracle database connection profile.
  final OracleConnectionProfileResponse? oracle,

  /// A PostgreSQL database connection profile.
  final PostgreSqlConnectionProfileResponse? postgresql,

  /// The database provider.
  final String? provider,

  /// The current connection profile state (e.g. DRAFT, READY, or FAILED).
  final String? state,

  /// The timestamp when the resource was last updated. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alloydb': ?alloydb?.toMap(),
      'cloudsql': ?cloudsql?.toMap(),
      'createTime': ?createTime,
      'displayName': ?displayName,
      'error': ?error?.toMap(),
      'labels': ?labels,
      'mysql': ?mysql?.toMap(),
      'name': ?name,
      'oracle': ?oracle?.toMap(),
      'postgresql': ?postgresql?.toMap(),
      'provider': ?provider,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alloydb: pulumi.decodeNullableObject(
        map['alloydb'],
        AlloyDbConnectionProfileResponse.fromMap,
      ),
      cloudsql: pulumi.decodeNullableObject(
        map['cloudsql'],
        CloudSqlConnectionProfileResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(map['error'], StatusResponse.fromMap),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mysql: pulumi.decodeNullableObject(
        map['mysql'],
        MySqlConnectionProfileResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oracle: pulumi.decodeNullableObject(
        map['oracle'],
        OracleConnectionProfileResponse.fromMap,
      ),
      postgresql: pulumi.decodeNullableObject(
        map['postgresql'],
        PostgreSqlConnectionProfileResponse.fromMap,
      ),
      provider: pulumi.decodeOptional(map['provider'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
