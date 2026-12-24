// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleConditionBooleanExpressionEvaluateAnalysis({
  /// ARN of the Mail Manager Add On.
  required final pulumi.Input<String> analyzer,

  /// Result field returned by the Add On. Must contain between 1 and 256 characters.
  required final pulumi.Input<String> resultField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'analyzer': analyzer, 'resultField': resultField};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyzer: pulumi.decodeInput(map['analyzer'], pulumi.decodeString),
      resultField: pulumi.decodeInput(map['resultField'], pulumi.decodeString),
    );
  }
}
