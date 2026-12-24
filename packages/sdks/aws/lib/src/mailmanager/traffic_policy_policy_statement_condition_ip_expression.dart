// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement_condition_ip_expression_evaluate.dart';

class const TrafficPolicyPolicyStatementConditionIpExpression({
  /// Operand evaluated by the expression. See `policy_statement.condition.ip_expression.evaluate` Block below.
  final pulumi.Input<
    TrafficPolicyPolicyStatementConditionIpExpressionEvaluate?
  >?
  evaluate,

  /// IP address operator used for the comparison.
  required final pulumi.Input<String> operator,

  /// IPv4 CIDR ranges used for the comparison.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluate':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionIpExpressionEvaluate,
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
        TrafficPolicyPolicyStatementConditionIpExpressionEvaluate.fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
