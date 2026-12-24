// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_projects_get_organization_policy_get_organization_policy_args_doc}
/// Arguments for getOrganizationPolicy.
/// {@endtemplate}
/// {@macro pulumi_projects_get_organization_policy_get_organization_policy_args_doc}
class const GetOrganizationPolicyArgs({
  /// (Required) The name of the Constraint the Policy is configuring, for example, `serviceuser.services`. Check out the [complete list of available constraints](https://docs.cloud.google.com/resource-manager/docs/organization-policy/understanding-constraints#available_constraints).
  required final pulumi.Input<String> constraint,

  /// The project ID.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'constraint': constraint, 'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraint: pulumi.decodeInput(map['constraint'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
