// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_connection_response.dart';
import 'express_route_circuit_peering_config_response.dart';
import 'express_route_circuit_stats_response.dart';
import 'express_route_connection_id_response.dart';
import 'ipv6_express_route_circuit_peering_config_response.dart';
import 'peer_express_route_circuit_connection_response.dart';
import 'sub_resource_response.dart';

/// Peering in an ExpressRouteCircuit resource.
class const ExpressRouteCircuitPeeringResponse({
  /// The Azure ASN.
  final pulumi.Input<int?>? azureASN,

  /// The list of circuit connections associated with Azure Private Peering for this circuit.
  final pulumi.Input<List<ExpressRouteCircuitConnectionResponse>?>? connections,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The ExpressRoute connection.
  final pulumi.Input<ExpressRouteConnectionIdResponse?>? expressRouteConnection,

  /// The GatewayManager Etag.
  final pulumi.Input<String?>? gatewayManagerEtag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The IPv6 peering configuration.
  final pulumi.Input<Ipv6ExpressRouteCircuitPeeringConfigResponse?>?
  ipv6PeeringConfig,

  /// Who was the last to modify the peering.
  required final pulumi.Input<String> lastModifiedBy,

  /// The Microsoft peering configuration.
  final pulumi.Input<ExpressRouteCircuitPeeringConfigResponse?>?
  microsoftPeeringConfig,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The peer ASN.
  final pulumi.Input<double?>? peerASN,

  /// The list of peered circuit connections associated with Azure Private Peering for this circuit.
  required final pulumi.Input<List<PeerExpressRouteCircuitConnectionResponse>>
  peeredConnections,

  /// The peering type.
  final pulumi.Input<String?>? peeringType,

  /// The primary port.
  final pulumi.Input<String?>? primaryAzurePort,

  /// The primary address prefix.
  final pulumi.Input<String?>? primaryPeerAddressPrefix,

  /// The provisioning state of the express route circuit peering resource.
  required final pulumi.Input<String> provisioningState,

  /// The reference to the RouteFilter resource.
  final pulumi.Input<SubResourceResponse?>? routeFilter,

  /// The secondary port.
  final pulumi.Input<String?>? secondaryAzurePort,

  /// The secondary address prefix.
  final pulumi.Input<String?>? secondaryPeerAddressPrefix,

  /// The shared key.
  final pulumi.Input<String?>? sharedKey,

  /// The peering state.
  final pulumi.Input<String?>? state,

  /// The peering stats of express route circuit.
  final pulumi.Input<ExpressRouteCircuitStatsResponse?>? stats,

  /// Type of the resource.
  required final pulumi.Input<String> type,

  /// The VLAN ID.
  final pulumi.Input<int?>? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureASN': ?azureASN,
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressRouteCircuitConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressRouteCircuitConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'expressRouteConnection':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteConnectionIdResponse,
            Map<String, dynamic>
          >(expressRouteConnection, (value) => value.toMap()),
      'gatewayManagerEtag': ?gatewayManagerEtag,
      'id': ?id,
      'ipv6PeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            Ipv6ExpressRouteCircuitPeeringConfigResponse,
            Map<String, dynamic>
          >(ipv6PeeringConfig, (value) => value.toMap()),
      'lastModifiedBy': lastModifiedBy,
      'microsoftPeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitPeeringConfigResponse,
            Map<String, dynamic>
          >(microsoftPeeringConfig, (value) => value.toMap()),
      'name': ?name,
      'peerASN': ?peerASN,
      'peeredConnections':
          pulumi.Input.mapInputValue<
            List<PeerExpressRouteCircuitConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            peeredConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PeerExpressRouteCircuitConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'peeringType': ?peeringType,
      'primaryAzurePort': ?primaryAzurePort,
      'primaryPeerAddressPrefix': ?primaryPeerAddressPrefix,
      'provisioningState': provisioningState,
      'routeFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(routeFilter, (value) => value.toMap()),
      'secondaryAzurePort': ?secondaryAzurePort,
      'secondaryPeerAddressPrefix': ?secondaryPeerAddressPrefix,
      'sharedKey': ?sharedKey,
      'state': ?state,
      'stats':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitStatsResponse,
            Map<String, dynamic>
          >(stats, (value) => value.toMap()),
      'type': type,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureASN: pulumi.decodeOptionalInput(map['azureASN'], pulumi.decodeInt),
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteCircuitConnectionResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      expressRouteConnection: pulumi.decodeOptionalObjectInput(
        map['expressRouteConnection'],
        ExpressRouteConnectionIdResponse.fromMap,
      ),
      gatewayManagerEtag: pulumi.decodeOptionalInput(
        map['gatewayManagerEtag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipv6PeeringConfig: pulumi.decodeOptionalObjectInput(
        map['ipv6PeeringConfig'],
        Ipv6ExpressRouteCircuitPeeringConfigResponse.fromMap,
      ),
      lastModifiedBy: pulumi.decodeInput(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      microsoftPeeringConfig: pulumi.decodeOptionalObjectInput(
        map['microsoftPeeringConfig'],
        ExpressRouteCircuitPeeringConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerASN: pulumi.decodeOptionalInput(map['peerASN'], pulumi.decodeNumber),
      peeredConnections: pulumi.decodeInput(
        map['peeredConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PeerExpressRouteCircuitConnectionResponse.fromMap,
        ),
      ),
      peeringType: pulumi.decodeOptionalInput(
        map['peeringType'],
        pulumi.decodeString,
      ),
      primaryAzurePort: pulumi.decodeOptionalInput(
        map['primaryAzurePort'],
        pulumi.decodeString,
      ),
      primaryPeerAddressPrefix: pulumi.decodeOptionalInput(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routeFilter: pulumi.decodeOptionalObjectInput(
        map['routeFilter'],
        SubResourceResponse.fromMap,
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
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stats: pulumi.decodeOptionalObjectInput(
        map['stats'],
        ExpressRouteCircuitStatsResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vlanId: pulumi.decodeOptionalInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
