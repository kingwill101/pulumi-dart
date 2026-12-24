// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipv6_circuit_connection_config_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getExpressRouteCircuitConnection.
class const GetExpressRouteCircuitConnectionResult({
  /// /29 IP address space to carve out Customer addresses for tunnels.
  final String? addressPrefix,

  /// The authorization key.
  final String? authorizationKey,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Express Route Circuit connection state.
  final String? circuitConnectionStatus,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Reference to Express Route Circuit Private Peering Resource of the circuit initiating connection.
  final SubResourceResponse? expressRouteCircuitPeering,

  /// Resource ID.
  final String? id,

  /// IPv6 Address PrefixProperties of the express route circuit connection.
  final Ipv6CircuitConnectionConfigResponse? ipv6CircuitConnectionConfig,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// Reference to Express Route Circuit Private Peering Resource of the peered circuit.
  final SubResourceResponse? peerExpressRouteCircuitPeering,

  /// The provisioning state of the express route circuit connection resource.
  final String? provisioningState,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'authorizationKey': ?authorizationKey,
      'azureApiVersion': ?azureApiVersion,
      'circuitConnectionStatus': ?circuitConnectionStatus,
      'etag': ?etag,
      'expressRouteCircuitPeering': ?expressRouteCircuitPeering?.toMap(),
      'id': ?id,
      'ipv6CircuitConnectionConfig': ?ipv6CircuitConnectionConfig?.toMap(),
      'name': ?name,
      'peerExpressRouteCircuitPeering': ?peerExpressRouteCircuitPeering
          ?.toMap(),
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptional(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      authorizationKey: pulumi.decodeOptional(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      circuitConnectionStatus: pulumi.decodeOptional(
        map['circuitConnectionStatus'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expressRouteCircuitPeering: pulumi.decodeNullableObject(
        map['expressRouteCircuitPeering'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6CircuitConnectionConfig: pulumi.decodeNullableObject(
        map['ipv6CircuitConnectionConfig'],
        Ipv6CircuitConnectionConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerExpressRouteCircuitPeering: pulumi.decodeNullableObject(
        map['peerExpressRouteCircuitPeering'],
        SubResourceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
