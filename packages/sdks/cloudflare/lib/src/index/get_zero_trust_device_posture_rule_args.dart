// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_device_posture_rule_get_zero_trust_device_posture_rule_args_doc}
/// Arguments for getZeroTrustDevicePostureRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_posture_rule_get_zero_trust_device_posture_rule_args_doc}
class const GetZeroTrustDevicePostureRuleArgs({
  final pulumi.Input<String?>? accountId,

  /// API UUID.
  required final pulumi.Input<String> ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'ruleId': ruleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
    );
  }
}
