// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_i_ampolicy_iampolicy_args_doc}
/// The set of arguments for IAMPolicy.
/// {@endtemplate}
/// {@macro pulumi_organizations_i_ampolicy_iampolicy_args_doc}
class const IAMPolicyArgs({
  /// The organization id of the target organization.
  required final pulumi.Input<String> orgId,

  /// The `gcp.organizations.getIAMPolicy` data source that represents
  /// the IAM policy that will be applied to the organization. The policy will be
  /// merged with any existing policy applied to the organization.
  ///
  /// Changing this updates the policy.
  ///
  /// Deleting this removes all policies from the organization, locking out users without
  /// organization-level access.
  required final pulumi.Input<String> policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'orgId': orgId, 'policyData': policyData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      policyData: pulumi.decodeInput(map['policyData'], pulumi.decodeString),
    );
  }
}
