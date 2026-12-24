// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_set_rule_unless_boolean_expression_evaluate.dart';

class const RuleSetRuleUnlessBooleanExpression({
  /// Operand evaluated by the expression. Exactly one of `analysis`, `attribute`, or `isInAddressList` must be configured.
  final pulumi.Input<RuleSetRuleUnlessBooleanExpressionEvaluate?>? evaluate,

  /// Boolean matching operator. Valid values are `IS_TRUE` and `IS_FALSE`.
  required final pulumi.Input<String> operator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluate':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleUnlessBooleanExpressionEvaluate,
            Map<String, dynamic>
          >(evaluate, (value) => value.toMap()),
      'operator': operator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluate: pulumi.decodeOptionalObjectInput(
        map['evaluate'],
        RuleSetRuleUnlessBooleanExpressionEvaluate.fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
    );
  }
}
