// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_group_attachment_target.dart';

/// {@template pulumi_vpclattice_target_group_attachment_target_group_attachment_args_doc}
/// The set of arguments for TargetGroupAttachment.
/// {@endtemplate}
/// {@macro pulumi_vpclattice_target_group_attachment_target_group_attachment_args_doc}
class const TargetGroupAttachmentArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Target to register with the target group. See `target` Block for details.
  required final pulumi.Input<TargetGroupAttachmentTarget> target,

  /// ID or ARN of the target group.
  required final pulumi.Input<String> targetGroupIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'target':
          pulumi.Input.mapInputValue<
            TargetGroupAttachmentTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'targetGroupIdentifier': targetGroupIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      target: pulumi.decodeObjectInput(
        map['target'],
        TargetGroupAttachmentTarget.fromMap,
      ),
      targetGroupIdentifier: pulumi.decodeInput(
        map['targetGroupIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
