// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'forward_ssh_tunnel_connectivity_response.dart';
import 'gcs_profile_response.dart';
import 'mysql_profile_response.dart';
import 'oracle_profile_response.dart';
import 'postgresql_profile_response.dart';
import 'private_connectivity_response.dart';

/// Result data returned by getConnectionProfile.
class const GetConnectionProfileResult({
  /// BigQuery Connection Profile configuration.
  final Map<String, dynamic>? bigqueryProfile,

  /// The create time of the resource.
  final String? createTime,

  /// Display name.
  final String? displayName,

  /// Forward SSH tunnel connectivity.
  final ForwardSshTunnelConnectivityResponse? forwardSshConnectivity,

  /// Cloud Storage ConnectionProfile configuration.
  final GcsProfileResponse? gcsProfile,

  /// Labels.
  final Map<String, String>? labels,

  /// MySQL ConnectionProfile configuration.
  final MysqlProfileResponse? mysqlProfile,

  /// The resource's name.
  final String? name,

  /// Oracle ConnectionProfile configuration.
  final OracleProfileResponse? oracleProfile,

  /// PostgreSQL Connection Profile configuration.
  final PostgresqlProfileResponse? postgresqlProfile,

  /// Private connectivity.
  final PrivateConnectivityResponse? privateConnectivity,

  /// Static Service IP connectivity.
  final Map<String, dynamic>? staticServiceIpConnectivity,

  /// The update time of the resource.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryProfile': ?bigqueryProfile,
      'createTime': ?createTime,
      'displayName': ?displayName,
      'forwardSshConnectivity': ?forwardSshConnectivity?.toMap(),
      'gcsProfile': ?gcsProfile?.toMap(),
      'labels': ?labels,
      'mysqlProfile': ?mysqlProfile?.toMap(),
      'name': ?name,
      'oracleProfile': ?oracleProfile?.toMap(),
      'postgresqlProfile': ?postgresqlProfile?.toMap(),
      'privateConnectivity': ?privateConnectivity?.toMap(),
      'staticServiceIpConnectivity': ?staticServiceIpConnectivity,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryProfile: pulumi.decodeOptional(
        map['bigqueryProfile'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      forwardSshConnectivity: pulumi.decodeNullableObject(
        map['forwardSshConnectivity'],
        ForwardSshTunnelConnectivityResponse.fromMap,
      ),
      gcsProfile: pulumi.decodeNullableObject(
        map['gcsProfile'],
        GcsProfileResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mysqlProfile: pulumi.decodeNullableObject(
        map['mysqlProfile'],
        MysqlProfileResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oracleProfile: pulumi.decodeNullableObject(
        map['oracleProfile'],
        OracleProfileResponse.fromMap,
      ),
      postgresqlProfile: pulumi.decodeNullableObject(
        map['postgresqlProfile'],
        PostgresqlProfileResponse.fromMap,
      ),
      privateConnectivity: pulumi.decodeNullableObject(
        map['privateConnectivity'],
        PrivateConnectivityResponse.fromMap,
      ),
      staticServiceIpConnectivity: pulumi.decodeOptional(
        map['staticServiceIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
