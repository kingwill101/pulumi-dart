// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_internet_gateway_attachment_internet_gateway_attachment_args_doc}
/// The set of arguments for InternetGatewayAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2_internet_gateway_attachment_internet_gateway_attachment_args_doc}
class const InternetGatewayAttachmentArgs({
  /// The ID of the internet gateway.
  required final pulumi.Input<String> internetGatewayId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the VPC.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetGatewayId': internetGatewayId,
      'region': ?region,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetGatewayId: pulumi.decodeInput(
        map['internetGatewayId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
