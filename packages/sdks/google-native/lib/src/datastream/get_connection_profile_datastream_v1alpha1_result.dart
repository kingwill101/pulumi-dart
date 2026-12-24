// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'forward_ssh_tunnel_connectivity_response_datastream_v1alpha1.dart';
import 'gcs_profile_response_datastream_v1alpha1.dart';
import 'mysql_profile_response_datastream_v1alpha1.dart';
import 'oracle_profile_response_datastream_v1alpha1.dart';
import 'private_connectivity_response_datastream_v1alpha1.dart';

/// Result data returned by getConnectionProfile.
class const GetConnectionProfileDatastreamV1alpha1Result({
  /// The create time of the resource.
  final String? createTime,

  /// Display name.
  final String? displayName,

  /// Forward SSH tunnel connectivity.
  final ForwardSshTunnelConnectivityResponseDatastreamV1alpha1?
  forwardSshConnectivity,

  /// Cloud Storage ConnectionProfile configuration.
  final GcsProfileResponseDatastreamV1alpha1? gcsProfile,

  /// Labels.
  final Map<String, String>? labels,

  /// MySQL ConnectionProfile configuration.
  final MysqlProfileResponseDatastreamV1alpha1? mysqlProfile,

  /// The resource's name.
  final String? name,

  /// No connectivity option chosen.
  final Map<String, dynamic>? noConnectivity,

  /// Oracle ConnectionProfile configuration.
  final OracleProfileResponseDatastreamV1alpha1? oracleProfile,

  /// Private connectivity.
  final PrivateConnectivityResponseDatastreamV1alpha1? privateConnectivity,

  /// Static Service IP connectivity.
  final Map<String, dynamic>? staticServiceIpConnectivity,

  /// The update time of the resource.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'forwardSshConnectivity': ?forwardSshConnectivity?.toMap(),
      'gcsProfile': ?gcsProfile?.toMap(),
      'labels': ?labels,
      'mysqlProfile': ?mysqlProfile?.toMap(),
      'name': ?name,
      'noConnectivity': ?noConnectivity,
      'oracleProfile': ?oracleProfile?.toMap(),
      'privateConnectivity': ?privateConnectivity?.toMap(),
      'staticServiceIpConnectivity': ?staticServiceIpConnectivity,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      forwardSshConnectivity: pulumi.decodeNullableObject(
        map['forwardSshConnectivity'],
        ForwardSshTunnelConnectivityResponseDatastreamV1alpha1.fromMap,
      ),
      gcsProfile: pulumi.decodeNullableObject(
        map['gcsProfile'],
        GcsProfileResponseDatastreamV1alpha1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mysqlProfile: pulumi.decodeNullableObject(
        map['mysqlProfile'],
        MysqlProfileResponseDatastreamV1alpha1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      noConnectivity: pulumi.decodeOptional(
        map['noConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      oracleProfile: pulumi.decodeNullableObject(
        map['oracleProfile'],
        OracleProfileResponseDatastreamV1alpha1.fromMap,
      ),
      privateConnectivity: pulumi.decodeNullableObject(
        map['privateConnectivity'],
        PrivateConnectivityResponseDatastreamV1alpha1.fromMap,
      ),
      staticServiceIpConnectivity: pulumi.decodeOptional(
        map['staticServiceIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
