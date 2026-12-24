// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement_condition_string_expression_evaluate.dart';

class const TrafficPolicyPolicyStatementConditionStringExpression({
  /// Operand evaluated by the expression. See `policy_statement.condition.string_expression.evaluate` Block below.
  final pulumi.Input<
    TrafficPolicyPolicyStatementConditionStringExpressionEvaluate?
  >?
  evaluate,

  /// String operator used for the comparison.
  required final pulumi.Input<String> operator,

  /// Strings used for the comparison.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluate':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionStringExpressionEvaluate,
            Map<String, dynamic>
          >(evaluate, (value) => value.toMap()),
      'operator': operator,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluate: pulumi.decodeOptionalObjectInput(
        map['evaluate'],
        TrafficPolicyPolicyStatementConditionStringExpressionEvaluate.fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
