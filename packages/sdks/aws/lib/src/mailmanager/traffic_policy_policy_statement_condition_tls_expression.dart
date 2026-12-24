// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement_condition_tls_expression_evaluate.dart';

class const TrafficPolicyPolicyStatementConditionTlsExpression({
  /// Operand evaluated by the expression. See `policy_statement.condition.tls_expression.evaluate` Block below.
  final pulumi.Input<
    TrafficPolicyPolicyStatementConditionTlsExpressionEvaluate?
  >?
  evaluate,

  /// TLS policy operator used for the comparison.
  required final pulumi.Input<String> operator,

  /// TLS policy used for the comparison.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluate':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionTlsExpressionEvaluate,
            Map<String, dynamic>
          >(evaluate, (value) => value.toMap()),
      'operator': operator,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluate: pulumi.decodeOptionalObjectInput(
        map['evaluate'],
        TrafficPolicyPolicyStatementConditionTlsExpressionEvaluate.fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
