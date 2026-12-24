// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_peering_config.dart';
import 'ipv6_express_route_circuit_peering_config.dart';

/// {@template pulumi_network_express_route_cross_connection_peering_args_doc}
/// The set of arguments for ExpressRouteCrossConnectionPeering.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_cross_connection_peering_args_doc}
class const ExpressRouteCrossConnectionPeeringArgs({
  /// The name of the ExpressRouteCrossConnection.
  required final pulumi.Input<String> crossConnectionName,

  /// The GatewayManager Etag.
  final pulumi.Input<String?>? gatewayManagerEtag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The IPv6 peering configuration.
  final pulumi.Input<Ipv6ExpressRouteCircuitPeeringConfig?>? ipv6PeeringConfig,

  /// The Microsoft peering configuration.
  final pulumi.Input<ExpressRouteCircuitPeeringConfig?>? microsoftPeeringConfig,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The peer ASN.
  final pulumi.Input<double?>? peerASN,

  /// The name of the peering.
  final pulumi.Input<String?>? peeringName,

  /// The peering type.
  final pulumi.Input<dynamic>? peeringType,

  /// The primary address prefix.
  final pulumi.Input<String?>? primaryPeerAddressPrefix,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The secondary address prefix.
  final pulumi.Input<String?>? secondaryPeerAddressPrefix,

  /// The shared key.
  final pulumi.Input<String?>? sharedKey,

  /// The peering state.
  final pulumi.Input<dynamic>? state,

  /// The VLAN ID.
  final pulumi.Input<int?>? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossConnectionName': crossConnectionName,
      'gatewayManagerEtag': ?gatewayManagerEtag,
      'id': ?id,
      'ipv6PeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            Ipv6ExpressRouteCircuitPeeringConfig,
            Map<String, dynamic>
          >(ipv6PeeringConfig, (value) => value.toMap()),
      'microsoftPeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitPeeringConfig,
            Map<String, dynamic>
          >(microsoftPeeringConfig, (value) => value.toMap()),
      'name': ?name,
      'peerASN': ?peerASN,
      'peeringName': ?peeringName,
      'peeringType': ?peeringType,
      'primaryPeerAddressPrefix': ?primaryPeerAddressPrefix,
      'resourceGroupName': resourceGroupName,
      'secondaryPeerAddressPrefix': ?secondaryPeerAddressPrefix,
      'sharedKey': ?sharedKey,
      'state': ?state,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossConnectionName: pulumi.decodeInput(
        map['crossConnectionName'],
        pulumi.decodeString,
      ),
      gatewayManagerEtag: pulumi.decodeOptionalInput(
        map['gatewayManagerEtag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipv6PeeringConfig: pulumi.decodeOptionalObjectInput(
        map['ipv6PeeringConfig'],
        Ipv6ExpressRouteCircuitPeeringConfig.fromMap,
      ),
      microsoftPeeringConfig: pulumi.decodeOptionalObjectInput(
        map['microsoftPeeringConfig'],
        ExpressRouteCircuitPeeringConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerASN: pulumi.decodeOptionalInput(map['peerASN'], pulumi.decodeNumber),
      peeringName: pulumi.decodeOptionalInput(
        map['peeringName'],
        pulumi.decodeString,
      ),
      peeringType: pulumi.decodeOptionalInput(
        map['peeringType'],
        (value) => value,
      ),
      primaryPeerAddressPrefix: pulumi.decodeOptionalInput(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryPeerAddressPrefix: pulumi.decodeOptionalInput(
        map['secondaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      vlanId: pulumi.decodeOptionalInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
