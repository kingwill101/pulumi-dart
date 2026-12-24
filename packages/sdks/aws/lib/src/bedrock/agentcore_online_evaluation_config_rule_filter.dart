// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_online_evaluation_config_rule_filter_value.dart';

class const AgentcoreOnlineEvaluationConfigRuleFilter({
  /// Key or field name to filter on within the agent trace data.
  required final pulumi.Input<String> key,

  /// Comparison operator. Valid values: `Equals`, `NotEquals`, `GreaterThan`, `LessThan`, `GreaterThanOrEqual`, `LessThanOrEqual`, `Contains`, `NotContains`.
  required final pulumi.Input<String> operator,

  /// Value to compare against. See `value` Block below.
  required final pulumi.Input<AgentcoreOnlineEvaluationConfigRuleFilterValue>
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'operator': operator,
      'value':
          pulumi.Input.mapInputValue<
            AgentcoreOnlineEvaluationConfigRuleFilterValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        AgentcoreOnlineEvaluationConfigRuleFilterValue.fromMap,
      ),
    );
  }
}
