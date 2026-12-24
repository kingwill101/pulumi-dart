// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'risk_behavior_behaviors.dart';

/// Input properties used for looking up and filtering RiskBehavior resources.
class const RiskBehaviorState({
  final pulumi.Input<String?>? accountId,

  /// Settings for each behavior to update, keyed by behavior ID.
  final pulumi.Input<Map<String, RiskBehaviorBehaviors>?>? behaviors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'behaviors':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, RiskBehaviorBehaviors>,
            Map<String, Map<String, dynamic>>
          >(
            behaviors,
            (value) =>
                pulumi.Input.encodeMapValues<
                  RiskBehaviorBehaviors,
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
        (value) => pulumi.decodeObjectMap(value, RiskBehaviorBehaviors.fromMap),
      ),
    );
  }
}
