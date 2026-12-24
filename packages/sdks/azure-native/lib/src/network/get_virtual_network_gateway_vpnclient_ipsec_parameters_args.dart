// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_gateway_vpnclient_ipsec_parameters_args_doc}
/// Arguments for getVirtualNetworkGatewayVpnclientIpsecParameters.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_gateway_vpnclient_ipsec_parameters_args_doc}
class const GetVirtualNetworkGatewayVpnclientIpsecParametersArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The virtual network gateway name.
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
