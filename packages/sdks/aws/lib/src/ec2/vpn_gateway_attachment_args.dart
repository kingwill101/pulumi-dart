// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpn_gateway_attachment_vpn_gateway_attachment_args_doc}
/// The set of arguments for VpnGatewayAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpn_gateway_attachment_vpn_gateway_attachment_args_doc}
class const VpnGatewayAttachmentArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC.
  required final pulumi.Input<String> vpcId,

  /// ID of the Virtual Private Gateway.
  required final pulumi.Input<String> vpnGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'vpcId': vpcId,
      'vpnGatewayId': vpnGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
      vpnGatewayId: pulumi.decodeInput(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
