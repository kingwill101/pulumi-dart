// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_role_policies_exclusive_role_policies_exclusive_args_doc}
/// The set of arguments for RolePoliciesExclusive.
/// {@endtemplate}
/// {@macro pulumi_iam_role_policies_exclusive_role_policies_exclusive_args_doc}
class const RolePoliciesExclusiveArgs({
  /// A list of inline policy names to be assigned to the role. Policies attached to this role but not configured in this argument will be removed.
  required final pulumi.Input<List<String>> policyNames,

  /// IAM role name.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyNames': policyNames, 'roleName': roleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyNames: pulumi.decodeInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
