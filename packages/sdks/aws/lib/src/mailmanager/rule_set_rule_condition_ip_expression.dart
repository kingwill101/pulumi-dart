// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_set_rule_condition_ip_expression_evaluate.dart';

class const RuleSetRuleConditionIpExpression({
  /// Left-hand operand of the expression.
  final pulumi.Input<RuleSetRuleConditionIpExpressionEvaluate?>? evaluate,

  /// CIDR matching operator. Valid values are `CIDR_MATCHES` and `NOT_CIDR_MATCHES`.
  required final pulumi.Input<String> operator,

  /// List of IP CIDR ranges against which the sender IP address is evaluated. Between 1 and 10 values are supported.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluate':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionIpExpressionEvaluate,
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
        RuleSetRuleConditionIpExpressionEvaluate.fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
