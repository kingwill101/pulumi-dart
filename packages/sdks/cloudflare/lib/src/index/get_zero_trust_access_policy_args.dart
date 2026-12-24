// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_policy_get_zero_trust_access_policy_args_doc}
/// Arguments for getZeroTrustAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_policy_get_zero_trust_access_policy_args_doc}
class const GetZeroTrustAccessPolicyArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The UUID of the policy
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'policyId': policyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
