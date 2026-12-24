// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_proxy_auth.dart';

/// Result data returned by getProxy.
class const GetProxyResult({
  /// ARN of the DB Proxy.
  final String? arn,

  /// Configuration(s) with authorization mechanisms to connect to the associated instance or cluster. See the `auth` block below.
  final List<GetProxyAuth>? auths,

  /// Whether the proxy includes detailed information about SQL statements in its logs.
  final bool? debugLogging,

  /// Default authentication scheme that the proxy uses for client connections to the proxy and connections from the proxy to the underlying database.
  final String? defaultAuthScheme,

  /// Endpoint that you can use to connect to the DB proxy.
  final String? endpoint,

  /// Network type of the DB proxy endpoint.
  final String? endpointNetworkType,

  /// Kinds of databases that the proxy can connect to.
  final String? engineFamily,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Number of seconds a connection to the proxy can have no activity before the proxy drops the client connection.
  final int? idleClientTimeout,
  final String? name,
  final String? region,

  /// Whether TLS encryption is required for connections to the proxy.
  final bool? requireTls,

  /// ARN for the IAM role that the proxy uses to access Amazon Secrets Manager.
  final String? roleArn,

  /// Network type that the proxy uses to connect to the target database.
  final String? targetConnectionNetworkType,

  /// Provides the VPC ID of the DB proxy.
  final String? vpcId,

  /// Provides a list of VPC security groups that the proxy belongs to.
  final List<String>? vpcSecurityGroupIds,

  /// EC2 subnet IDs for the proxy.
  final List<String>? vpcSubnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'auths': ?switch (auths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetProxyAuth, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'debugLogging': ?debugLogging,
      'defaultAuthScheme': ?defaultAuthScheme,
      'endpoint': ?endpoint,
      'endpointNetworkType': ?endpointNetworkType,
      'engineFamily': ?engineFamily,
      'id': ?id,
      'idleClientTimeout': ?idleClientTimeout,
      'name': ?name,
      'region': ?region,
      'requireTls': ?requireTls,
      'roleArn': ?roleArn,
      'targetConnectionNetworkType': ?targetConnectionNetworkType,
      'vpcId': ?vpcId,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'vpcSubnetIds': ?vpcSubnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      auths: pulumi.decodeOptional(
        map['auths'],
        (value) => pulumi.decodeObjectList(value, GetProxyAuth.fromMap),
      ),
      debugLogging: pulumi.decodeOptional(
        map['debugLogging'],
        pulumi.decodeBool,
      ),
      defaultAuthScheme: pulumi.decodeOptional(
        map['defaultAuthScheme'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      endpointNetworkType: pulumi.decodeOptional(
        map['endpointNetworkType'],
        pulumi.decodeString,
      ),
      engineFamily: pulumi.decodeOptional(
        map['engineFamily'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleClientTimeout: pulumi.decodeOptional(
        map['idleClientTimeout'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requireTls: pulumi.decodeOptional(map['requireTls'], pulumi.decodeBool),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      targetConnectionNetworkType: pulumi.decodeOptional(
        map['targetConnectionNetworkType'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
      vpcSecurityGroupIds: pulumi.decodeOptional(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcSubnetIds: pulumi.decodeOptional(
        map['vpcSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
