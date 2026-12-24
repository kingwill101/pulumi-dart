// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_projects_i_ampolicy_iampolicy_args_doc}
/// The set of arguments for IAMPolicy.
/// {@endtemplate}
/// {@macro pulumi_projects_i_ampolicy_iampolicy_args_doc}
class const IAMPolicyArgs({
  /// The `gcp.organizations.getIAMPolicy` data source that represents
  /// the IAM policy that will be applied to the project. The policy will be
  /// merged with any existing policy applied to the project.
  ///
  /// Changing this updates the policy.
  ///
  /// Deleting this removes all policies from the project, locking out users without
  /// organization-level access.
  required final pulumi.Input<String> policyData,

  /// The project id of the target project. This is not
  /// inferred from the provider.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyData': policyData, 'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyData: pulumi.decodeInput(map['policyData'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
