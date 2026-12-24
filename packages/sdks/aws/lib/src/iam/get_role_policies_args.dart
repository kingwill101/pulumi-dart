// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_role_policies_get_role_policies_args_doc}
/// Arguments for getRolePolicies.
/// {@endtemplate}
/// {@macro pulumi_iam_get_role_policies_get_role_policies_args_doc}
class const GetRolePoliciesArgs({
  /// Name of the IAM role.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roleName': roleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
