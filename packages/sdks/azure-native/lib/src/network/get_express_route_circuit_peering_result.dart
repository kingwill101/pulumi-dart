// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_connection_response.dart';
import 'express_route_circuit_peering_config_response.dart';
import 'express_route_circuit_stats_response.dart';
import 'express_route_connection_id_response.dart';
import 'ipv6_express_route_circuit_peering_config_response.dart';
import 'peer_express_route_circuit_connection_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getExpressRouteCircuitPeering.
class const GetExpressRouteCircuitPeeringResult({
  /// The Azure ASN.
  final int? azureASN,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The list of circuit connections associated with Azure Private Peering for this circuit.
  final List<ExpressRouteCircuitConnectionResponse>? connections,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The ExpressRoute connection.
  final ExpressRouteConnectionIdResponse? expressRouteConnection,

  /// The GatewayManager Etag.
  final String? gatewayManagerEtag,

  /// Resource ID.
  final String? id,

  /// The IPv6 peering configuration.
  final Ipv6ExpressRouteCircuitPeeringConfigResponse? ipv6PeeringConfig,

  /// Who was the last to modify the peering.
  final String? lastModifiedBy,

  /// The Microsoft peering configuration.
  final ExpressRouteCircuitPeeringConfigResponse? microsoftPeeringConfig,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The peer ASN.
  final double? peerASN,

  /// The list of peered circuit connections associated with Azure Private Peering for this circuit.
  final List<PeerExpressRouteCircuitConnectionResponse>? peeredConnections,

  /// The peering type.
  final String? peeringType,

  /// The primary port.
  final String? primaryAzurePort,

  /// The primary address prefix.
  final String? primaryPeerAddressPrefix,

  /// The provisioning state of the express route circuit peering resource.
  final String? provisioningState,

  /// The reference to the RouteFilter resource.
  final SubResourceResponse? routeFilter,

  /// The secondary port.
  final String? secondaryAzurePort,

  /// The secondary address prefix.
  final String? secondaryPeerAddressPrefix,

  /// The shared key.
  final String? sharedKey,

  /// The peering state.
  final String? state,

  /// The peering stats of express route circuit.
  final ExpressRouteCircuitStatsResponse? stats,

  /// Type of the resource.
  final String? type,

  /// The VLAN ID.
  final int? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureASN': ?azureASN,
      'azureApiVersion': ?azureApiVersion,
      'connections': ?switch (connections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExpressRouteCircuitConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'expressRouteConnection': ?expressRouteConnection?.toMap(),
      'gatewayManagerEtag': ?gatewayManagerEtag,
      'id': ?id,
      'ipv6PeeringConfig': ?ipv6PeeringConfig?.toMap(),
      'lastModifiedBy': ?lastModifiedBy,
      'microsoftPeeringConfig': ?microsoftPeeringConfig?.toMap(),
      'name': ?name,
      'peerASN': ?peerASN,
      'peeredConnections': ?switch (peeredConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PeerExpressRouteCircuitConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'peeringType': ?peeringType,
      'primaryAzurePort': ?primaryAzurePort,
      'primaryPeerAddressPrefix': ?primaryPeerAddressPrefix,
      'provisioningState': ?provisioningState,
      'routeFilter': ?routeFilter?.toMap(),
      'secondaryAzurePort': ?secondaryAzurePort,
      'secondaryPeerAddressPrefix': ?secondaryPeerAddressPrefix,
      'sharedKey': ?sharedKey,
      'state': ?state,
      'stats': ?stats?.toMap(),
      'type': ?type,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureASN: pulumi.decodeOptional(map['azureASN'], pulumi.decodeInt),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connections: pulumi.decodeOptional(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteCircuitConnectionResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expressRouteConnection: pulumi.decodeNullableObject(
        map['expressRouteConnection'],
        ExpressRouteConnectionIdResponse.fromMap,
      ),
      gatewayManagerEtag: pulumi.decodeOptional(
        map['gatewayManagerEtag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6PeeringConfig: pulumi.decodeNullableObject(
        map['ipv6PeeringConfig'],
        Ipv6ExpressRouteCircuitPeeringConfigResponse.fromMap,
      ),
      lastModifiedBy: pulumi.decodeOptional(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      microsoftPeeringConfig: pulumi.decodeNullableObject(
        map['microsoftPeeringConfig'],
        ExpressRouteCircuitPeeringConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerASN: pulumi.decodeOptional(map['peerASN'], pulumi.decodeNumber),
      peeredConnections: pulumi.decodeOptional(
        map['peeredConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PeerExpressRouteCircuitConnectionResponse.fromMap,
        ),
      ),
      peeringType: pulumi.decodeOptional(
        map['peeringType'],
        pulumi.decodeString,
      ),
      primaryAzurePort: pulumi.decodeOptional(
        map['primaryAzurePort'],
        pulumi.decodeString,
      ),
      primaryPeerAddressPrefix: pulumi.decodeOptional(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routeFilter: pulumi.decodeNullableObject(
        map['routeFilter'],
        SubResourceResponse.fromMap,
      ),
      secondaryAzurePort: pulumi.decodeOptional(
        map['secondaryAzurePort'],
        pulumi.decodeString,
      ),
      secondaryPeerAddressPrefix: pulumi.decodeOptional(
        map['secondaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeOptional(map['sharedKey'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stats: pulumi.decodeNullableObject(
        map['stats'],
        ExpressRouteCircuitStatsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vlanId: pulumi.decodeOptional(map['vlanId'], pulumi.decodeInt),
    );
  }
}
