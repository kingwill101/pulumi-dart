// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_gateway_get_virtual_network_gateway_args_doc}
/// Arguments for getVirtualNetworkGateway.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_gateway_get_virtual_network_gateway_args_doc}
class const GetVirtualNetworkGatewayArgs({
  /// Specifies the name of the Virtual Network Gateway.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group the Virtual Network Gateway is located in.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
