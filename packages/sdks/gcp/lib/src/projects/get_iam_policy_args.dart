// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_projects_get_iam_policy_get_iam_policy_args_doc}
/// Arguments for getIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_projects_get_iam_policy_get_iam_policy_args_doc}
class const GetIamPolicyArgs({
  /// The project id of the target project. This is not
  /// inferred from the provider.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
