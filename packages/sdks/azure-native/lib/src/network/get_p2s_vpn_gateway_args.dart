// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_p2s_vpn_gateway_args_doc}
/// Arguments for getP2sVpnGateway.
/// {@endtemplate}
/// {@macro pulumi_network_get_p2s_vpn_gateway_args_doc}
class const GetP2sVpnGatewayArgs({
  /// The name of the gateway.
  required final pulumi.Input<String> gatewayName,

  /// The resource group name of the P2SVpnGateway.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayName': gatewayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
