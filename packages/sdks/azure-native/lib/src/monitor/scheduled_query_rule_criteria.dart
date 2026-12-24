// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition.dart';

/// The rule criteria that defines the conditions of the scheduled query rule.
class const ScheduledQueryRuleCriteria({
  /// A list of conditions to evaluate against the specified scopes
  final pulumi.Input<List<Condition>?>? allOf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allOf':
          ?pulumi.Input.mapOptionalInputValue<
            List<Condition>,
            List<Map<String, dynamic>>
          >(
            allOf,
            (value) => pulumi.Input.encodeList<Condition, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeOptionalInput(
        map['allOf'],
        (value) => pulumi.decodeObjectList(value, Condition.fromMap),
      ),
    );
  }
}
