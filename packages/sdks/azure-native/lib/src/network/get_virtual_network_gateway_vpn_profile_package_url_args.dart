// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_gateway_vpn_profile_package_url_args_doc}
/// Arguments for getVirtualNetworkGatewayVpnProfilePackageUrl.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_gateway_vpn_profile_package_url_args_doc}
class const GetVirtualNetworkGatewayVpnProfilePackageUrlArgs({
  /// The name of the resource group.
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
