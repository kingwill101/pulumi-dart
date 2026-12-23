// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AlertRuleTelemetryRuleQuery {
  /// Query expression.
  final pulumi.Input<String> expression;
  /// Query language of the expression. Valid values: `SQL`, `PROMQL`.
  final pulumi.Input<String> language;

  /// Creates a new [AlertRuleTelemetryRuleQuery].
  /// [expression] Query expression.
  /// [language] Query language of the expression. Valid values: `SQL`, `PROMQL`.
  const AlertRuleTelemetryRuleQuery({
    required this.expression,
    required this.language,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': expression,
      'language': language,
    };
  }

  factory AlertRuleTelemetryRuleQuery.fromMap(Map<String, dynamic> map) {
    return AlertRuleTelemetryRuleQuery(
      expression: pulumi.Input.fromValue(map['expression'] as String),
      language: pulumi.Input.fromValue(map['language'] as String),
    );
  }
}
