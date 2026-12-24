// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'risk_behavior_behaviors.dart';

/// {@template pulumi_index_risk_behavior_risk_behavior_args_doc}
/// The set of arguments for RiskBehavior.
/// {@endtemplate}
/// {@macro pulumi_index_risk_behavior_risk_behavior_args_doc}
class const RiskBehaviorArgs({
  required final pulumi.Input<String> accountId,

  /// Settings for each behavior to update, keyed by behavior ID.
  required final pulumi.Input<Map<String, RiskBehaviorBehaviors>> behaviors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'behaviors':
          pulumi.Input.mapInputValue<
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
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      behaviors: pulumi.decodeInput(
        map['behaviors'],
        (value) => pulumi.decodeObjectMap(value, RiskBehaviorBehaviors.fromMap),
      ),
    );
  }
}
