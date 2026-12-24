// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement_condition.dart';

class const TrafficPolicyPolicyStatement({
  /// Action applied when all conditions match. Valid values are `ALLOW` and `DENY`.
  required final pulumi.Input<String> action,

  /// Conditions evaluated by the statement. See `condition` Block below.
  final pulumi.Input<List<TrafficPolicyPolicyStatementCondition>?>? conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficPolicyPolicyStatementCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficPolicyPolicyStatementCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          TrafficPolicyPolicyStatementCondition.fromMap,
        ),
      ),
    );
  }
}
