// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_user_policy_attachments_exclusive_user_policy_attachments_exclusive_args_doc}
/// The set of arguments for UserPolicyAttachmentsExclusive.
/// {@endtemplate}
/// {@macro pulumi_iam_user_policy_attachments_exclusive_user_policy_attachments_exclusive_args_doc}
class const UserPolicyAttachmentsExclusiveArgs({
  /// A list of managed IAM policy ARNs to be attached to the user. Policies attached to this user but not configured in this argument will be removed.
  required final pulumi.Input<List<String>> policyArns,

  /// IAM user name.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyArns': policyArns, 'userName': userName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyArns: pulumi.decodeInput(
        map['policyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
