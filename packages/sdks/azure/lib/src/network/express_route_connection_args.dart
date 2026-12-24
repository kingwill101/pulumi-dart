// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_connection_routing.dart';

/// {@template pulumi_network_express_route_connection_express_route_connection_args_doc}
/// The set of arguments for ExpressRouteConnection.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_connection_express_route_connection_args_doc}
class const ExpressRouteConnectionArgs({
  /// The authorization key to establish the Express Route Connection.
  final pulumi.Input<String?>? authorizationKey,
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// The ID of the Express Route Circuit Peering that this Express Route Connection connects with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> expressRouteCircuitPeeringId,

  /// Specified whether Fast Path is enabled for Virtual Wan Firewall Hub. Defaults to `false`.
  final pulumi.Input<bool?>? expressRouteGatewayBypassEnabled,

  /// The ID of the Express Route Gateway that this Express Route Connection connects with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> expressRouteGatewayId,

  /// Is Internet security enabled for this Express Route Connection? Defaults to `false`.
  final pulumi.Input<bool?>? internetSecurityEnabled,

  /// The name which should be used for this Express Route Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<bool?>? privateLinkFastPathEnabled,

  /// A `routing` block as defined below.
  final pulumi.Input<ExpressRouteConnectionRouting?>? routing,

  /// The routing weight associated to the Express Route Connection. Possible value is between `0` and `32000`. Defaults to `0`.
  final pulumi.Input<int?>? routingWeight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'enableInternetSecurity': ?enableInternetSecurity,
      'expressRouteCircuitPeeringId': expressRouteCircuitPeeringId,
      'expressRouteGatewayBypassEnabled': ?expressRouteGatewayBypassEnabled,
      'expressRouteGatewayId': expressRouteGatewayId,
      'internetSecurityEnabled': ?internetSecurityEnabled,
      'name': ?name,
      'privateLinkFastPathEnabled': ?privateLinkFastPathEnabled,
      'routing':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteConnectionRouting,
            Map<String, dynamic>
          >(routing, (value) => value.toMap()),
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
      expressRouteCircuitPeeringId: pulumi.decodeInput(
        map['expressRouteCircuitPeeringId'],
        pulumi.decodeString,
      ),
      expressRouteGatewayBypassEnabled: pulumi.decodeOptionalInput(
        map['expressRouteGatewayBypassEnabled'],
        pulumi.decodeBool,
      ),
      expressRouteGatewayId: pulumi.decodeInput(
        map['expressRouteGatewayId'],
        pulumi.decodeString,
      ),
      internetSecurityEnabled: pulumi.decodeOptionalInput(
        map['internetSecurityEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateLinkFastPathEnabled: pulumi.decodeOptionalInput(
        map['privateLinkFastPathEnabled'],
        pulumi.decodeBool,
      ),
      routing: pulumi.decodeOptionalObjectInput(
        map['routing'],
        ExpressRouteConnectionRouting.fromMap,
      ),
      routingWeight: pulumi.decodeOptionalInput(
        map['routingWeight'],
        pulumi.decodeInt,
      ),
    );
  }
}
