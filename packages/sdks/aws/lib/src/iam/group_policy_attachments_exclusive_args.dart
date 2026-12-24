// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_group_policy_attachments_exclusive_group_policy_attachments_exclusive_args_doc}
/// The set of arguments for GroupPolicyAttachmentsExclusive.
/// {@endtemplate}
/// {@macro pulumi_iam_group_policy_attachments_exclusive_group_policy_attachments_exclusive_args_doc}
class const GroupPolicyAttachmentsExclusiveArgs({
  /// IAM group name.
  required final pulumi.Input<String> groupName,

  /// A list of managed IAM policy ARNs to be attached to the group. Policies attached to this group but not configured in this argument will be removed.
  required final pulumi.Input<List<String>> policyArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupName': groupName, 'policyArns': policyArns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      policyArns: pulumi.decodeInput(
        map['policyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
