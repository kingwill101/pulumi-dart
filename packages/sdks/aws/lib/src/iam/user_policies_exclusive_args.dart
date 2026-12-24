// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_user_policies_exclusive_user_policies_exclusive_args_doc}
/// The set of arguments for UserPoliciesExclusive.
/// {@endtemplate}
/// {@macro pulumi_iam_user_policies_exclusive_user_policies_exclusive_args_doc}
class const UserPoliciesExclusiveArgs({
  /// A list of inline policy names to be assigned to the user. Policies attached to this user but not configured in this argument will be removed.
  required final pulumi.Input<List<String>> policyNames,

  /// IAM user name.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyNames': policyNames, 'userName': userName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyNames: pulumi.decodeInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
