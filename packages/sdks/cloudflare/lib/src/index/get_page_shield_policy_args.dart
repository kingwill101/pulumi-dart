// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_page_shield_policy_get_page_shield_policy_args_doc}
/// Arguments for getPageShieldPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_get_page_shield_policy_get_page_shield_policy_args_doc}
class const GetPageShieldPolicyArgs({
  /// Identifier
  required final pulumi.Input<String> policyId,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyId': policyId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
