// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleTelemetryRuleQuery({
  /// Query expression.
  required final pulumi.Input<String> expression,

  /// Query language of the expression. Valid values: `SQL`, `PROMQL`.
  required final pulumi.Input<String> language,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expression': expression, 'language': language};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      language: pulumi.decodeInput(map['language'], pulumi.decodeString),
    );
  }
}
