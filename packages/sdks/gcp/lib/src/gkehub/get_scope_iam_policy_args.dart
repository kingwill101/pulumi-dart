// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkehub_get_scope_iam_policy_get_scope_iam_policy_args_doc}
/// Arguments for getScopeIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_gkehub_get_scope_iam_policy_get_scope_iam_policy_args_doc}
class const GetScopeIamPolicyArgs({
  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'scopeId': scopeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
    );
  }
}
