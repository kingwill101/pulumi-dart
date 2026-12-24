// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_role_policy_attachments_exclusive_role_policy_attachments_exclusive_args_doc}
/// The set of arguments for RolePolicyAttachmentsExclusive.
/// {@endtemplate}
/// {@macro pulumi_iam_role_policy_attachments_exclusive_role_policy_attachments_exclusive_args_doc}
class const RolePolicyAttachmentsExclusiveArgs({
  /// A list of managed IAM policy ARNs to be attached to the role. Policies attached to this role but not configured in this argument will be removed.
  required final pulumi.Input<List<String>> policyArns,

  /// IAM role name.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyArns': policyArns, 'roleName': roleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyArns: pulumi.decodeInput(
        map['policyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
