// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alb_target_group_attachment_target_group_attachment_args_doc}
/// The set of arguments for TargetGroupAttachment.
/// {@endtemplate}
/// {@macro pulumi_alb_target_group_attachment_target_group_attachment_args_doc}
class const TargetGroupAttachmentArgs({
  /// The Availability Zone where the IP address of the target is to be registered. If the private IP address is outside of the VPC scope, this value must be set to `all`.
  final pulumi.Input<String?>? availabilityZone,

  /// The port on which targets receive traffic.
  final pulumi.Input<int?>? port,

  /// Server ID for the targets, consisting of the 0x prefix followed by 16 hexadecimal characters. The value must be unique at the listener level. Required if `aws.lb.TargetGroup` protocol is `QUIC` or `TCP_QUIC`. Not valid with other protocols. Forces replacement if modified.
  final pulumi.Input<String?>? quicServerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARN of the target group with which to register targets.
  required final pulumi.Input<String> targetGroupArn,

  /// The ID of the target. This is the Instance ID for an instance, or the container ID for an ECS container. If the target type is `ip`, specify an IP address. If the target type is `lambda`, specify the Lambda function ARN. If the target type is `alb`, specify the ALB ARN.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'port': ?port,
      'quicServerId': ?quicServerId,
      'region': ?region,
      'targetGroupArn': targetGroupArn,
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      quicServerId: pulumi.decodeOptionalInput(
        map['quicServerId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetGroupArn: pulumi.decodeInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
