// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_gateway_resiliency_information_args_doc}
/// Arguments for getVirtualNetworkGatewayResiliencyInformation.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_gateway_resiliency_information_args_doc}
class const GetVirtualNetworkGatewayResiliencyInformationArgs({
  /// Attempt to recalculate the Resiliency Information for the gateway
  final pulumi.Input<bool?>? attemptRefresh,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network gateway.
  required final pulumi.Input<String> virtualNetworkGatewayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attemptRefresh': ?attemptRefresh,
      'resourceGroupName': resourceGroupName,
      'virtualNetworkGatewayName': virtualNetworkGatewayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attemptRefresh: pulumi.decodeOptionalInput(
        map['attemptRefresh'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayName: pulumi.decodeInput(
        map['virtualNetworkGatewayName'],
        pulumi.decodeString,
      ),
    );
  }
}
