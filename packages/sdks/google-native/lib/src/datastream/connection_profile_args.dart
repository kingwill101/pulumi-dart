// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'forward_ssh_tunnel_connectivity.dart';
import 'gcs_profile.dart';
import 'mysql_profile.dart';
import 'oracle_profile.dart';
import 'postgresql_profile.dart';
import 'private_connectivity.dart';

/// {@template pulumi_datastream_v1_connection_profile_args_doc}
/// The set of arguments for ConnectionProfile.
/// {@endtemplate}
/// {@macro pulumi_datastream_v1_connection_profile_args_doc}
class const ConnectionProfileArgs({
  /// BigQuery Connection Profile configuration.
  final pulumi.Input<Map<String, dynamic>?>? bigqueryProfile,

  /// Required. The connection profile identifier.
  required final pulumi.Input<String> connectionProfileId,

  /// Display name.
  required final pulumi.Input<String> displayName,

  /// Optional. Create the connection profile without validating it.
  final pulumi.Input<bool?>? force,

  /// Forward SSH tunnel connectivity.
  final pulumi.Input<ForwardSshTunnelConnectivity?>? forwardSshConnectivity,

  /// Cloud Storage ConnectionProfile configuration.
  final pulumi.Input<GcsProfile?>? gcsProfile,

  /// Labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// MySQL ConnectionProfile configuration.
  final pulumi.Input<MysqlProfile?>? mysqlProfile,

  /// Oracle ConnectionProfile configuration.
  final pulumi.Input<OracleProfile?>? oracleProfile,

  /// PostgreSQL Connection Profile configuration.
  final pulumi.Input<PostgresqlProfile?>? postgresqlProfile,

  /// Private connectivity.
  final pulumi.Input<PrivateConnectivity?>? privateConnectivity,
  final pulumi.Input<String?>? project,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Static Service IP connectivity.
  final pulumi.Input<Map<String, dynamic>?>? staticServiceIpConnectivity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryProfile': ?bigqueryProfile,
      'connectionProfileId': connectionProfileId,
      'displayName': displayName,
      'force': ?force,
      'forwardSshConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ForwardSshTunnelConnectivity,
            Map<String, dynamic>
          >(forwardSshConnectivity, (value) => value.toMap()),
      'gcsProfile':
          ?pulumi.Input.mapOptionalInputValue<GcsProfile, Map<String, dynamic>>(
            gcsProfile,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'location': ?location,
      'mysqlProfile':
          ?pulumi.Input.mapOptionalInputValue<
            MysqlProfile,
            Map<String, dynamic>
          >(mysqlProfile, (value) => value.toMap()),
      'oracleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OracleProfile,
            Map<String, dynamic>
          >(oracleProfile, (value) => value.toMap()),
      'postgresqlProfile':
          ?pulumi.Input.mapOptionalInputValue<
            PostgresqlProfile,
            Map<String, dynamic>
          >(postgresqlProfile, (value) => value.toMap()),
      'privateConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectivity,
            Map<String, dynamic>
          >(privateConnectivity, (value) => value.toMap()),
      'project': ?project,
      'requestId': ?requestId,
      'staticServiceIpConnectivity': ?staticServiceIpConnectivity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryProfile: pulumi.decodeOptionalInput(
        map['bigqueryProfile'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      connectionProfileId: pulumi.decodeInput(
        map['connectionProfileId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      forwardSshConnectivity: pulumi.decodeOptionalObjectInput(
        map['forwardSshConnectivity'],
        ForwardSshTunnelConnectivity.fromMap,
      ),
      gcsProfile: pulumi.decodeOptionalObjectInput(
        map['gcsProfile'],
        GcsProfile.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mysqlProfile: pulumi.decodeOptionalObjectInput(
        map['mysqlProfile'],
        MysqlProfile.fromMap,
      ),
      oracleProfile: pulumi.decodeOptionalObjectInput(
        map['oracleProfile'],
        OracleProfile.fromMap,
      ),
      postgresqlProfile: pulumi.decodeOptionalObjectInput(
        map['postgresqlProfile'],
        PostgresqlProfile.fromMap,
      ),
      privateConnectivity: pulumi.decodeOptionalObjectInput(
        map['privateConnectivity'],
        PrivateConnectivity.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      staticServiceIpConnectivity: pulumi.decodeOptionalInput(
        map['staticServiceIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
