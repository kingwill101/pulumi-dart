// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_virtual_network_gateway_radius_secrets_args_doc}
/// Arguments for listVirtualNetworkGatewayRadiusSecrets.
/// {@endtemplate}
/// {@macro pulumi_network_list_virtual_network_gateway_radius_secrets_args_doc}
class const ListVirtualNetworkGatewayRadiusSecretsArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network gateway.
  required final pulumi.Input<String> virtualNetworkGatewayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualNetworkGatewayName': virtualNetworkGatewayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
