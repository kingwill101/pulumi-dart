// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_user_policy_attachment_user_policy_attachment_args_doc}
/// The set of arguments for UserPolicyAttachment.
/// {@endtemplate}
/// {@macro pulumi_iam_user_policy_attachment_user_policy_attachment_args_doc}
class const UserPolicyAttachmentArgs({
  /// The ARN of the policy you want to apply
  required final pulumi.Input<String> policyArn,

  /// The user the policy should be applied to
  required final pulumi.Input<dynamic> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyArn': policyArn, 'user': user};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyArn: pulumi.decodeInput(map['policyArn'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], (value) => value),
    );
  }
}
