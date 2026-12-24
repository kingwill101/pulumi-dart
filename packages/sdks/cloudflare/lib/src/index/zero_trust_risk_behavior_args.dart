// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_risk_behavior_behaviors.dart';

/// {@template pulumi_index_zero_trust_risk_behavior_zero_trust_risk_behavior_args_doc}
/// The set of arguments for ZeroTrustRiskBehavior.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_risk_behavior_zero_trust_risk_behavior_args_doc}
class const ZeroTrustRiskBehaviorArgs({
  required final pulumi.Input<String> accountId,

  /// Settings for each behavior to update, keyed by behavior ID.
  required final pulumi.Input<Map<String, ZeroTrustRiskBehaviorBehaviors>>
  behaviors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'behaviors':
          pulumi.Input.mapInputValue<
            Map<String, ZeroTrustRiskBehaviorBehaviors>,
            Map<String, Map<String, dynamic>>
          >(
            behaviors,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ZeroTrustRiskBehaviorBehaviors,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      behaviors: pulumi.decodeInput(
        map['behaviors'],
        (value) => pulumi.decodeObjectMap(
          value,
          ZeroTrustRiskBehaviorBehaviors.fromMap,
        ),
      ),
    );
  }
}
