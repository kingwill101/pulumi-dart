// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering InternetGatewayAttachment resources.
class const InternetGatewayAttachmentState({
  /// The ID of the internet gateway.
  final pulumi.Input<String?>? internetGatewayId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the VPC.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetGatewayId': ?internetGatewayId,
      'region': ?region,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetGatewayId: pulumi.decodeOptionalInput(
        map['internetGatewayId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
