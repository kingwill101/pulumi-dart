// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_group_policies_exclusive_group_policies_exclusive_args_doc}
/// The set of arguments for GroupPoliciesExclusive.
/// {@endtemplate}
/// {@macro pulumi_iam_group_policies_exclusive_group_policies_exclusive_args_doc}
class const GroupPoliciesExclusiveArgs({
  /// IAM group name.
  required final pulumi.Input<String> groupName,

  /// A list of inline policy names to be assigned to the group. Policies attached to this group but not configured in this argument will be removed.
  required final pulumi.Input<List<String>> policyNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'policyNames': policyNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      policyNames: pulumi.decodeInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
