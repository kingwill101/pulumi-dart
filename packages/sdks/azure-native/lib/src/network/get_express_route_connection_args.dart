// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_connection_args_doc}
/// Arguments for getExpressRouteConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_connection_args_doc}
class const GetExpressRouteConnectionArgs({
  /// The name of the ExpressRoute connection.
  required final pulumi.Input<String> connectionName,

  /// The name of the ExpressRoute gateway.
  required final pulumi.Input<String> expressRouteGatewayName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'expressRouteGatewayName': expressRouteGatewayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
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
