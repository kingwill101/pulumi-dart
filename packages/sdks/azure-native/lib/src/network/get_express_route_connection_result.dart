// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_peering_id_response.dart';
import 'routing_configuration_express_route_connection_response.dart';

/// Result data returned by getExpressRouteConnection.
class const GetExpressRouteConnectionResult({
  /// Authorization key to establish the connection.
  final String? authorizationKey,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Enable internet security.
  final bool? enableInternetSecurity,

  /// Bypass the ExpressRoute gateway when accessing private-links. ExpressRoute FastPath (expressRouteGatewayBypass) must be enabled.
  final bool? enablePrivateLinkFastPath,

  /// The ExpressRoute circuit peering.
  final ExpressRouteCircuitPeeringIdResponse? expressRouteCircuitPeering,

  /// Enable FastPath to vWan Firewall hub.
  final bool? expressRouteGatewayBypass,

  /// Resource ID.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// The provisioning state of the express route connection resource.
  final String? provisioningState,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final RoutingConfigurationExpressRouteConnectionResponse?
  routingConfiguration,

  /// The routing weight associated to the connection.
  final int? routingWeight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'azureApiVersion': ?azureApiVersion,
      'enableInternetSecurity': ?enableInternetSecurity,
      'enablePrivateLinkFastPath': ?enablePrivateLinkFastPath,
      'expressRouteCircuitPeering': ?expressRouteCircuitPeering?.toMap(),
      'expressRouteGatewayBypass': ?expressRouteGatewayBypass,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'routingConfiguration': ?routingConfiguration?.toMap(),
      'routingWeight': ?routingWeight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptional(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      enableInternetSecurity: pulumi.decodeOptional(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      enablePrivateLinkFastPath: pulumi.decodeOptional(
        map['enablePrivateLinkFastPath'],
        pulumi.decodeBool,
      ),
      expressRouteCircuitPeering: pulumi.decodeNullableObject(
        map['expressRouteCircuitPeering'],
        ExpressRouteCircuitPeeringIdResponse.fromMap,
      ),
      expressRouteGatewayBypass: pulumi.decodeOptional(
        map['expressRouteGatewayBypass'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routingConfiguration: pulumi.decodeNullableObject(
        map['routingConfiguration'],
        RoutingConfigurationExpressRouteConnectionResponse.fromMap,
      ),
      routingWeight: pulumi.decodeOptional(
        map['routingWeight'],
        pulumi.decodeInt,
      ),
    );
  }
}
