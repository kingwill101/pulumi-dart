// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_set_rule_condition_verdict_expression_evaluate.dart';

class const RuleSetRuleConditionVerdictExpression({
  /// Left-hand operand of the expression. Exactly one of `analysis` or `attribute` must be configured.
  final pulumi.Input<RuleSetRuleConditionVerdictExpressionEvaluate?>? evaluate,

  /// Verdict matching operator. Valid values are `EQUALS` and `NOT_EQUALS`.
  required final pulumi.Input<String> operator,

  /// List of verdict values. Valid values are `PASS`, `FAIL`, `GRAY`, and `PROCESSING_FAILED`. Between 1 and 10 values are supported.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluate':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionVerdictExpressionEvaluate,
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
        RuleSetRuleConditionVerdictExpressionEvaluate.fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
