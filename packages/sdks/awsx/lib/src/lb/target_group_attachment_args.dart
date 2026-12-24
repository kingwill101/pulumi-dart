// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/ec2.dart' as pulumi_aws_ec2;
import 'package:pulumi_aws/lambda.dart' as pulumi_aws_lambda;
import 'package:pulumi_aws/lb.dart' as pulumi_aws_lb;

/// {@template pulumi_lb_target_group_attachment_args_doc}
/// The set of arguments for TargetGroupAttachment.
/// {@endtemplate}
/// {@macro pulumi_lb_target_group_attachment_args_doc}
class const TargetGroupAttachmentArgs({
  /// EC2 Instance to attach to the Target Group. Exactly 1 of [instance], [instanceId], [lambda] or [lambdaArn] must be provided.
  final pulumi.Input<pulumi_aws_ec2.Instance?>? instance,

  /// ID of an EC2 Instance to attach to the Target Group. Exactly 1 of [instance], [instanceId], [lambda] or [lambdaArn] must be provided.
  final pulumi.Input<String?>? instanceId,

  /// Lambda Function to attach to the Target Group. Exactly 1 of [instance], [instanceId], [lambda] or [lambdaArn] must be provided.
  final pulumi.Input<pulumi_aws_lambda.FunctionType?>? lambda,

  /// ARN of a Lambda Function to attach to the Target Group. Exactly 1 of [instance], [instanceId], [lambda] or [lambdaArn] must be provided.
  final pulumi.Input<String?>? lambdaArn,

  /// Target Group to attach to. Exactly one of [targetGroup] or [targetGroupArn] must be specified.
  final pulumi.Input<pulumi_aws_lb.TargetGroup?>? targetGroup,

  /// ARN of the Target Group to attach to. Exactly one of [targetGroup] or [targetGroupArn] must be specified.
  final pulumi.Input<String?>? targetGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instance': ?instance,
      'instanceId': ?instanceId,
      'lambda': ?lambda,
      'lambdaArn': ?lambdaArn,
      'targetGroup': ?targetGroup,
      'targetGroupArn': ?targetGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        (value) => value as pulumi_aws_ec2.Instance,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      lambda: pulumi.decodeOptionalInput(
        map['lambda'],
        (value) => value as pulumi_aws_lambda.FunctionType,
      ),
      lambdaArn: pulumi.decodeOptionalInput(
        map['lambdaArn'],
        pulumi.decodeString,
      ),
      targetGroup: pulumi.decodeOptionalInput(
        map['targetGroup'],
        (value) => value as pulumi_aws_lb.TargetGroup,
      ),
      targetGroupArn: pulumi.decodeOptionalInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
