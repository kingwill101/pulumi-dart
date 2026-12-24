// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'forward_ssh_tunnel_connectivity_datastream_v1alpha1.dart';
import 'gcs_profile_datastream_v1alpha1.dart';
import 'mysql_profile_datastream_v1alpha1.dart';
import 'oracle_profile_datastream_v1alpha1.dart';
import 'private_connectivity_datastream_v1alpha1.dart';

/// {@template pulumi_datastream_v1alpha1_connection_profile_datastream_v1alpha1_args_doc}
/// The set of arguments for ConnectionProfile.
/// {@endtemplate}
/// {@macro pulumi_datastream_v1alpha1_connection_profile_datastream_v1alpha1_args_doc}
class const ConnectionProfileDatastreamV1alpha1Args({
  /// Required. The connection profile identifier.
  required final pulumi.Input<String> connectionProfileId,

  /// Display name.
  required final pulumi.Input<String> displayName,

  /// Forward SSH tunnel connectivity.
  final pulumi.Input<ForwardSshTunnelConnectivityDatastreamV1alpha1?>?
  forwardSshConnectivity,

  /// Cloud Storage ConnectionProfile configuration.
  final pulumi.Input<GcsProfileDatastreamV1alpha1?>? gcsProfile,

  /// Labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// MySQL ConnectionProfile configuration.
  final pulumi.Input<MysqlProfileDatastreamV1alpha1?>? mysqlProfile,

  /// No connectivity option chosen.
  final pulumi.Input<Map<String, dynamic>?>? noConnectivity,

  /// Oracle ConnectionProfile configuration.
  final pulumi.Input<OracleProfileDatastreamV1alpha1?>? oracleProfile,

  /// Private connectivity.
  final pulumi.Input<PrivateConnectivityDatastreamV1alpha1?>?
  privateConnectivity,
  final pulumi.Input<String?>? project,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Static Service IP connectivity.
  final pulumi.Input<Map<String, dynamic>?>? staticServiceIpConnectivity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionProfileId': connectionProfileId,
      'displayName': displayName,
      'forwardSshConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ForwardSshTunnelConnectivityDatastreamV1alpha1,
            Map<String, dynamic>
          >(forwardSshConnectivity, (value) => value.toMap()),
      'gcsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GcsProfileDatastreamV1alpha1,
            Map<String, dynamic>
          >(gcsProfile, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'mysqlProfile':
          ?pulumi.Input.mapOptionalInputValue<
            MysqlProfileDatastreamV1alpha1,
            Map<String, dynamic>
          >(mysqlProfile, (value) => value.toMap()),
      'noConnectivity': ?noConnectivity,
      'oracleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OracleProfileDatastreamV1alpha1,
            Map<String, dynamic>
          >(oracleProfile, (value) => value.toMap()),
      'privateConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectivityDatastreamV1alpha1,
            Map<String, dynamic>
          >(privateConnectivity, (value) => value.toMap()),
      'project': ?project,
      'requestId': ?requestId,
      'staticServiceIpConnectivity': ?staticServiceIpConnectivity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionProfileId: pulumi.decodeInput(
        map['connectionProfileId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      forwardSshConnectivity: pulumi.decodeOptionalObjectInput(
        map['forwardSshConnectivity'],
        ForwardSshTunnelConnectivityDatastreamV1alpha1.fromMap,
      ),
      gcsProfile: pulumi.decodeOptionalObjectInput(
        map['gcsProfile'],
        GcsProfileDatastreamV1alpha1.fromMap,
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
        MysqlProfileDatastreamV1alpha1.fromMap,
      ),
      noConnectivity: pulumi.decodeOptionalInput(
        map['noConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      oracleProfile: pulumi.decodeOptionalObjectInput(
        map['oracleProfile'],
        OracleProfileDatastreamV1alpha1.fromMap,
      ),
      privateConnectivity: pulumi.decodeOptionalObjectInput(
        map['privateConnectivity'],
        PrivateConnectivityDatastreamV1alpha1.fromMap,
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
