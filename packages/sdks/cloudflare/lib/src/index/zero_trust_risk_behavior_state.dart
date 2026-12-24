// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_risk_behavior_behaviors.dart';

/// Input properties used for looking up and filtering ZeroTrustRiskBehavior resources.
class const ZeroTrustRiskBehaviorState({
  final pulumi.Input<String?>? accountId,

  /// Settings for each behavior to update, keyed by behavior ID.
  final pulumi.Input<Map<String, ZeroTrustRiskBehaviorBehaviors>?>? behaviors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'behaviors':
          ?pulumi.Input.mapOptionalInputValue<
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      behaviors: pulumi.decodeOptionalInput(
        map['behaviors'],
        (value) => pulumi.decodeObjectMap(
          value,
          ZeroTrustRiskBehaviorBehaviors.fromMap,
        ),
      ),
    );
  }
}
