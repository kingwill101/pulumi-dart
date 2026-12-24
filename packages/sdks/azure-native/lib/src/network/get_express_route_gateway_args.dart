// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_gateway_args_doc}
/// Arguments for getExpressRouteGateway.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_gateway_args_doc}
class const GetExpressRouteGatewayArgs({
  /// The name of the ExpressRoute gateway.
  required final pulumi.Input<String> expressRouteGatewayName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRouteGatewayName': expressRouteGatewayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressRouteGatewayName: pulumi.decodeInput(
        map['expressRouteGatewayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
