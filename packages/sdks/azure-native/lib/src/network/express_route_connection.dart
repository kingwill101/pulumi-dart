// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_peering_id.dart';
import 'routing_configuration.dart';

/// ExpressRouteConnection resource.
class const ExpressRouteConnection({
  /// Authorization key to establish the connection.
  final pulumi.Input<String?>? authorizationKey,

  /// Enable internet security.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// Bypass the ExpressRoute gateway when accessing private-links. ExpressRoute FastPath (expressRouteGatewayBypass) must be enabled.
  final pulumi.Input<bool?>? enablePrivateLinkFastPath,

  /// The ExpressRoute circuit peering.
  required final pulumi.Input<ExpressRouteCircuitPeeringId>
  expressRouteCircuitPeering,

  /// Enable FastPath to vWan Firewall hub.
  final pulumi.Input<bool?>? expressRouteGatewayBypass,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource.
  required final pulumi.Input<String> name,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<RoutingConfiguration?>? routingConfiguration,

  /// The routing weight associated to the connection.
  final pulumi.Input<int?>? routingWeight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'enableInternetSecurity': ?enableInternetSecurity,
      'enablePrivateLinkFastPath': ?enablePrivateLinkFastPath,
      'expressRouteCircuitPeering':
          pulumi.Input.mapInputValue<
            ExpressRouteCircuitPeeringId,
            Map<String, dynamic>
          >(expressRouteCircuitPeering, (value) => value.toMap()),
      'expressRouteGatewayBypass': ?expressRouteGatewayBypass,
      'id': ?id,
      'name': name,
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfiguration,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
      'routingWeight': ?routingWeight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      enableInternetSecurity: pulumi.decodeOptionalInput(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      enablePrivateLinkFastPath: pulumi.decodeOptionalInput(
        map['enablePrivateLinkFastPath'],
        pulumi.decodeBool,
      ),
      expressRouteCircuitPeering: pulumi.decodeObjectInput(
        map['expressRouteCircuitPeering'],
        ExpressRouteCircuitPeeringId.fromMap,
      ),
      expressRouteGatewayBypass: pulumi.decodeOptionalInput(
        map['expressRouteGatewayBypass'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfiguration.fromMap,
      ),
      routingWeight: pulumi.decodeOptionalInput(
        map['routingWeight'],
        pulumi.decodeInt,
      ),
    );
  }
}
