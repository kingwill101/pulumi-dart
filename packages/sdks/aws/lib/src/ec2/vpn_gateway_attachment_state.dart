// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpnGatewayAttachment resources.
class const VpnGatewayAttachmentState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC.
  final pulumi.Input<String?>? vpcId,

  /// ID of the Virtual Private Gateway.
  final pulumi.Input<String?>? vpnGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'vpcId': ?vpcId,
      'vpnGatewayId': ?vpnGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpnGatewayId: pulumi.decodeOptionalInput(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
