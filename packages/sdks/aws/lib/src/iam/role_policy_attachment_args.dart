// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_role_policy_attachment_role_policy_attachment_args_doc}
/// The set of arguments for RolePolicyAttachment.
/// {@endtemplate}
/// {@macro pulumi_iam_role_policy_attachment_role_policy_attachment_args_doc}
class const RolePolicyAttachmentArgs({
  /// The ARN of the policy you want to apply
  required final pulumi.Input<String> policyArn,

  /// The name of the IAM role to which the policy should be applied
  required final pulumi.Input<dynamic> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyArn': policyArn, 'role': role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyArn: pulumi.decodeInput(map['policyArn'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], (value) => value),
    );
  }
}
