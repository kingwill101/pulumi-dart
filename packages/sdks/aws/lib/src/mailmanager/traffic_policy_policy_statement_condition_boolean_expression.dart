// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement_condition_boolean_expression_evaluate.dart';

class const TrafficPolicyPolicyStatementConditionBooleanExpression({
  /// Operand evaluated by the expression. See `policy_statement.condition.boolean_expression.evaluate` Block below.
  final pulumi.Input<
    TrafficPolicyPolicyStatementConditionBooleanExpressionEvaluate?
  >?
  evaluate,

  /// Boolean operator used for the comparison.
  required final pulumi.Input<String> operator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluate':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionBooleanExpressionEvaluate,
            Map<String, dynamic>
          >(evaluate, (value) => value.toMap()),
      'operator': operator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluate: pulumi.decodeOptionalObjectInput(
        map['evaluate'],
        TrafficPolicyPolicyStatementConditionBooleanExpressionEvaluate.fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
    );
  }
}
