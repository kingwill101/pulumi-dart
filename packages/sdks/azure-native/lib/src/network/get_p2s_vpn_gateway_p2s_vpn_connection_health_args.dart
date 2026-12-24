// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_p2s_vpn_gateway_p2s_vpn_connection_health_args_doc}
/// Arguments for getP2sVpnGatewayP2sVpnConnectionHealth.
/// {@endtemplate}
/// {@macro pulumi_network_get_p2s_vpn_gateway_p2s_vpn_connection_health_args_doc}
class const GetP2sVpnGatewayP2sVpnConnectionHealthArgs({
  /// The name of the P2SVpnGateway.
  required final pulumi.Input<String> gatewayName,

  /// The name of the resource group.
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
