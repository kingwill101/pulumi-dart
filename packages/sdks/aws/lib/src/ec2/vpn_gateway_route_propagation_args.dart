// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpn_gateway_route_propagation_vpn_gateway_route_propagation_args_doc}
/// The set of arguments for VpnGatewayRoutePropagation.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpn_gateway_route_propagation_vpn_gateway_route_propagation_args_doc}
class const VpnGatewayRoutePropagationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the `aws.ec2.RouteTable` to propagate routes into.
  required final pulumi.Input<String> routeTableId,

  /// ID of the `aws.ec2.VpnGateway` to propagate routes from.
  required final pulumi.Input<String> vpnGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'routeTableId': routeTableId,
      'vpnGatewayId': vpnGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeTableId: pulumi.decodeInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      vpnGatewayId: pulumi.decodeInput(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
