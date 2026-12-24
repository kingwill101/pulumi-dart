// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_risk_behavior_get_zero_trust_risk_behavior_args_doc}
/// Arguments for getZeroTrustRiskBehavior.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_risk_behavior_get_zero_trust_risk_behavior_args_doc}
class const GetZeroTrustRiskBehaviorArgs({
  required final pulumi.Input<String> accountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
    );
  }
}
