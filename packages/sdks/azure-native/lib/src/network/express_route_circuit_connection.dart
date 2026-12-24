// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipv6_circuit_connection_config.dart';
import 'sub_resource.dart';

/// Express Route Circuit Connection in an ExpressRouteCircuitPeering resource.
class const ExpressRouteCircuitConnection({
  /// /29 IP address space to carve out Customer addresses for tunnels.
  final pulumi.Input<String?>? addressPrefix,

  /// The authorization key.
  final pulumi.Input<String?>? authorizationKey,

  /// Reference to Express Route Circuit Private Peering Resource of the circuit initiating connection.
  final pulumi.Input<SubResource?>? expressRouteCircuitPeering,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// IPv6 Address PrefixProperties of the express route circuit connection.
  final pulumi.Input<Ipv6CircuitConnectionConfig?>? ipv6CircuitConnectionConfig,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Reference to Express Route Circuit Private Peering Resource of the peered circuit.
  final pulumi.Input<SubResource?>? peerExpressRouteCircuitPeering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'authorizationKey': ?authorizationKey,
      'expressRouteCircuitPeering':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(expressRouteCircuitPeering, (value) => value.toMap()),
      'id': ?id,
      'ipv6CircuitConnectionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            Ipv6CircuitConnectionConfig,
            Map<String, dynamic>
          >(ipv6CircuitConnectionConfig, (value) => value.toMap()),
      'name': ?name,
      'peerExpressRouteCircuitPeering':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(peerExpressRouteCircuitPeering, (value) => value.toMap()),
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
      expressRouteCircuitPeering: pulumi.decodeOptionalObjectInput(
        map['expressRouteCircuitPeering'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipv6CircuitConnectionConfig: pulumi.decodeOptionalObjectInput(
        map['ipv6CircuitConnectionConfig'],
        Ipv6CircuitConnectionConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerExpressRouteCircuitPeering: pulumi.decodeOptionalObjectInput(
        map['peerExpressRouteCircuitPeering'],
        SubResource.fromMap,
      ),
    );
  }
}
