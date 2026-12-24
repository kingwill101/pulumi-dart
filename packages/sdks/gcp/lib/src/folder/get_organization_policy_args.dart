// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_folder_get_organization_policy_get_organization_policy_args_doc}
/// Arguments for getOrganizationPolicy.
/// {@endtemplate}
/// {@macro pulumi_folder_get_organization_policy_get_organization_policy_args_doc}
class const GetOrganizationPolicyArgs({
  /// (Required) The name of the Constraint the Policy is configuring, for example, `serviceuser.services`. Check out the [complete list of available constraints](https://docs.cloud.google.com/resource-manager/docs/organization-policy/understanding-constraints#available_constraints).
  required final pulumi.Input<String> constraint,

  /// The resource name of the folder to set the policy for. Its format is folders/{folder_id}.
  required final pulumi.Input<String> folder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'constraint': constraint, 'folder': folder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraint: pulumi.decodeInput(map['constraint'], pulumi.decodeString),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
    );
  }
}
