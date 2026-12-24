// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_autoscaling_attachment_attachment_args_doc}
/// The set of arguments for Attachment.
/// {@endtemplate}
/// {@macro pulumi_autoscaling_attachment_attachment_args_doc}
class const AttachmentArgs({
  /// Name of ASG to associate with the ELB.
  required final pulumi.Input<String> autoscalingGroupName,

  /// Name of the ELB.
  final pulumi.Input<String?>? elb,

  /// ARN of a load balancer target group.
  final pulumi.Input<String?>? lbTargetGroupArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingGroupName': autoscalingGroupName,
      'elb': ?elb,
      'lbTargetGroupArn': ?lbTargetGroupArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingGroupName: pulumi.decodeInput(
        map['autoscalingGroupName'],
        pulumi.decodeString,
      ),
      elb: pulumi.decodeOptionalInput(map['elb'], pulumi.decodeString),
      lbTargetGroupArn: pulumi.decodeOptionalInput(
        map['lbTargetGroupArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
