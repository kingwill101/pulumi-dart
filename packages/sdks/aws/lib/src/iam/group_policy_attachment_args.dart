// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_group_policy_attachment_group_policy_attachment_args_doc}
/// The set of arguments for GroupPolicyAttachment.
/// {@endtemplate}
/// {@macro pulumi_iam_group_policy_attachment_group_policy_attachment_args_doc}
class const GroupPolicyAttachmentArgs({
  /// The group the policy should be applied to
  required final pulumi.Input<dynamic> group,

  /// The ARN of the policy you want to apply
  required final pulumi.Input<String> policyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'group': group, 'policyArn': policyArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeInput(map['group'], (value) => value),
      policyArn: pulumi.decodeInput(map['policyArn'], pulumi.decodeString),
    );
  }
}
