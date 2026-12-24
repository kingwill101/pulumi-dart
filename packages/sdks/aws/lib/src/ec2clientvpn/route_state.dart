// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Route resources.
class const RouteState({
  /// The ID of the Client VPN endpoint.
  final pulumi.Input<String?>? clientVpnEndpointId,

  /// A brief description of the route.
  final pulumi.Input<String?>? description,

  /// The IPv4 or IPv6 address range, in CIDR notation, of the route destination.
  final pulumi.Input<String?>? destinationCidrBlock,

  /// Indicates how the Client VPN route was added. Will be `add-route` for routes created by this resource.
  final pulumi.Input<String?>? origin,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the Subnet to route the traffic through. It must already be attached to the Client VPN. Required for VPC-based Client VPN endpoints. Not applicable for Transit Gateway-based Client VPN endpoints.
  final pulumi.Input<String?>? targetVpcSubnetId,

  /// The ID of the Transit Gateway attachment, if the route targets a Transit Gateway-based Client VPN endpoint.
  final pulumi.Input<String?>? transitGatewayAttachmentId,

  /// The type of the route.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientVpnEndpointId': ?clientVpnEndpointId,
      'description': ?description,
      'destinationCidrBlock': ?destinationCidrBlock,
      'origin': ?origin,
      'region': ?region,
      'targetVpcSubnetId': ?targetVpcSubnetId,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientVpnEndpointId: pulumi.decodeOptionalInput(
        map['clientVpnEndpointId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationCidrBlock: pulumi.decodeOptionalInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      origin: pulumi.decodeOptionalInput(map['origin'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetVpcSubnetId: pulumi.decodeOptionalInput(
        map['targetVpcSubnetId'],
        pulumi.decodeString,
      ),
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
