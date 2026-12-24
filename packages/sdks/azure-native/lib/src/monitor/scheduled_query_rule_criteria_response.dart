// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_response.dart';

/// The rule criteria that defines the conditions of the scheduled query rule.
class const ScheduledQueryRuleCriteriaResponse({
  /// A list of conditions to evaluate against the specified scopes
  final pulumi.Input<List<ConditionResponse>?>? allOf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allOf':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionResponse>,
            List<Map<String, dynamic>>
          >(
            allOf,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeOptionalInput(
        map['allOf'],
        (value) => pulumi.decodeObjectList(value, ConditionResponse.fromMap),
      ),
    );
  }
}
