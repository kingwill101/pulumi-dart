// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_connection.dart';
import 'express_route_circuit_peering_config.dart';
import 'express_route_circuit_stats.dart';
import 'ipv6_express_route_circuit_peering_config.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_express_route_circuit_peering_args_doc}
/// The set of arguments for ExpressRouteCircuitPeering.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_circuit_peering_args_doc}
class const ExpressRouteCircuitPeeringArgs({
  /// The Azure ASN.
  final pulumi.Input<int?>? azureASN,

  /// The name of the express route circuit.
  required final pulumi.Input<String> circuitName,

  /// The list of circuit connections associated with Azure Private Peering for this circuit.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<ExpressRouteCircuitConnection>?>? connections,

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

  /// The primary port.
  final pulumi.Input<String?>? primaryAzurePort,

  /// The primary address prefix.
  final pulumi.Input<String?>? primaryPeerAddressPrefix,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The reference to the RouteFilter resource.
  final pulumi.Input<SubResource?>? routeFilter,

  /// The secondary port.
  final pulumi.Input<String?>? secondaryAzurePort,

  /// The secondary address prefix.
  final pulumi.Input<String?>? secondaryPeerAddressPrefix,

  /// The shared key.
  final pulumi.Input<String?>? sharedKey,

  /// The peering state.
  final pulumi.Input<dynamic>? state,

  /// The peering stats of express route circuit.
  final pulumi.Input<ExpressRouteCircuitStats?>? stats,

  /// The VLAN ID.
  final pulumi.Input<int?>? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureASN': ?azureASN,
      'circuitName': circuitName,
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressRouteCircuitConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressRouteCircuitConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'primaryAzurePort': ?primaryAzurePort,
      'primaryPeerAddressPrefix': ?primaryPeerAddressPrefix,
      'resourceGroupName': resourceGroupName,
      'routeFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(routeFilter, (value) => value.toMap()),
      'secondaryAzurePort': ?secondaryAzurePort,
      'secondaryPeerAddressPrefix': ?secondaryPeerAddressPrefix,
      'sharedKey': ?sharedKey,
      'state': ?state,
      'stats':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitStats,
            Map<String, dynamic>
          >(stats, (value) => value.toMap()),
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureASN: pulumi.decodeOptionalInput(map['azureASN'], pulumi.decodeInt),
      circuitName: pulumi.decodeInput(map['circuitName'], pulumi.decodeString),
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteCircuitConnection.fromMap,
        ),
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
      primaryAzurePort: pulumi.decodeOptionalInput(
        map['primaryAzurePort'],
        pulumi.decodeString,
      ),
      primaryPeerAddressPrefix: pulumi.decodeOptionalInput(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeFilter: pulumi.decodeOptionalObjectInput(
        map['routeFilter'],
        SubResource.fromMap,
      ),
      secondaryAzurePort: pulumi.decodeOptionalInput(
        map['secondaryAzurePort'],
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
      stats: pulumi.decodeOptionalObjectInput(
        map['stats'],
        ExpressRouteCircuitStats.fromMap,
      ),
      vlanId: pulumi.decodeOptionalInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
