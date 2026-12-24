// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_any_of_or_leaf_condition.dart';

/// An Activity Log Alert rule condition that is met when all its member conditions are met.
class const AlertRuleAllOfCondition({
  /// The list of Activity Log Alert rule conditions.
  required final pulumi.Input<List<AlertRuleAnyOfOrLeafCondition>> allOf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allOf':
          pulumi.Input.mapInputValue<
            List<AlertRuleAnyOfOrLeafCondition>,
            List<Map<String, dynamic>>
          >(
            allOf,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnyOfOrLeafCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeInput(
        map['allOf'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnyOfOrLeafCondition.fromMap,
        ),
      ),
    );
  }
}
