// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_gateway_connection_args_doc}
/// Arguments for getVirtualNetworkGatewayConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_gateway_connection_args_doc}
class const GetVirtualNetworkGatewayConnectionArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network gateway connection.
  required final pulumi.Input<String> virtualNetworkGatewayConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualNetworkGatewayConnectionName':
          virtualNetworkGatewayConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayConnectionName: pulumi.decodeInput(
        map['virtualNetworkGatewayConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
