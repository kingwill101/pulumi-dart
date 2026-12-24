// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipv6_circuit_connection_config_response.dart';
import 'sub_resource_response.dart';

/// Express Route Circuit Connection in an ExpressRouteCircuitPeering resource.
class const ExpressRouteCircuitConnectionResponse({
  /// /29 IP address space to carve out Customer addresses for tunnels.
  final pulumi.Input<String?>? addressPrefix,

  /// The authorization key.
  final pulumi.Input<String?>? authorizationKey,

  /// Express Route Circuit connection state.
  required final pulumi.Input<String> circuitConnectionStatus,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Reference to Express Route Circuit Private Peering Resource of the circuit initiating connection.
  final pulumi.Input<SubResourceResponse?>? expressRouteCircuitPeering,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// IPv6 Address PrefixProperties of the express route circuit connection.
  final pulumi.Input<Ipv6CircuitConnectionConfigResponse?>?
  ipv6CircuitConnectionConfig,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Reference to Express Route Circuit Private Peering Resource of the peered circuit.
  final pulumi.Input<SubResourceResponse?>? peerExpressRouteCircuitPeering,

  /// The provisioning state of the express route circuit connection resource.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'authorizationKey': ?authorizationKey,
      'circuitConnectionStatus': circuitConnectionStatus,
      'etag': etag,
      'expressRouteCircuitPeering':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(expressRouteCircuitPeering, (value) => value.toMap()),
      'id': ?id,
      'ipv6CircuitConnectionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            Ipv6CircuitConnectionConfigResponse,
            Map<String, dynamic>
          >(ipv6CircuitConnectionConfig, (value) => value.toMap()),
      'name': ?name,
      'peerExpressRouteCircuitPeering':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(peerExpressRouteCircuitPeering, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      circuitConnectionStatus: pulumi.decodeInput(
        map['circuitConnectionStatus'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      expressRouteCircuitPeering: pulumi.decodeOptionalObjectInput(
        map['expressRouteCircuitPeering'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipv6CircuitConnectionConfig: pulumi.decodeOptionalObjectInput(
        map['ipv6CircuitConnectionConfig'],
        Ipv6CircuitConnectionConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerExpressRouteCircuitPeering: pulumi.decodeOptionalObjectInput(
        map['peerExpressRouteCircuitPeering'],
        SubResourceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
