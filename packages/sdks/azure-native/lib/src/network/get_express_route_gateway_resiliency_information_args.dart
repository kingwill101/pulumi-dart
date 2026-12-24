// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_gateway_resiliency_information_args_doc}
/// Arguments for getExpressRouteGatewayResiliencyInformation.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_gateway_resiliency_information_args_doc}
class const GetExpressRouteGatewayResiliencyInformationArgs({
  /// Whether to attempt a refresh of the resiliency information.
  final pulumi.Input<bool?>? attemptRefresh,

  /// The name of the ExpressRoute gateway.
  required final pulumi.Input<String> expressRouteGatewayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attemptRefresh': ?attemptRefresh,
      'expressRouteGatewayName': expressRouteGatewayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attemptRefresh: pulumi.decodeOptionalInput(
        map['attemptRefresh'],
        pulumi.decodeBool,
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
