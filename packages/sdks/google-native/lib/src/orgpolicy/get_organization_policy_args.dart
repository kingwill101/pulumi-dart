// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orgpolicy_v2_get_organization_policy_args_doc}
/// Arguments for getOrganizationPolicy.
/// {@endtemplate}
/// {@macro pulumi_orgpolicy_v2_get_organization_policy_args_doc}
class const GetOrganizationPolicyArgs({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'policyId': policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
