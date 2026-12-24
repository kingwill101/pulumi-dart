// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2clientvpn_route_route_args_doc}
/// The set of arguments for Route.
/// {@endtemplate}
/// {@macro pulumi_ec2clientvpn_route_route_args_doc}
class const RouteArgs({
  /// The ID of the Client VPN endpoint.
  required final pulumi.Input<String> clientVpnEndpointId,

  /// A brief description of the route.
  final pulumi.Input<String?>? description,

  /// The IPv4 or IPv6 address range, in CIDR notation, of the route destination.
  required final pulumi.Input<String> destinationCidrBlock,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the Subnet to route the traffic through. It must already be attached to the Client VPN. Required for VPC-based Client VPN endpoints. Not applicable for Transit Gateway-based Client VPN endpoints.
  final pulumi.Input<String?>? targetVpcSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientVpnEndpointId': clientVpnEndpointId,
      'description': ?description,
      'destinationCidrBlock': destinationCidrBlock,
      'region': ?region,
      'targetVpcSubnetId': ?targetVpcSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientVpnEndpointId: pulumi.decodeInput(
        map['clientVpnEndpointId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationCidrBlock: pulumi.decodeInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetVpcSubnetId: pulumi.decodeOptionalInput(
        map['targetVpcSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
