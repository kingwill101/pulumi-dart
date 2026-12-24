// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrafficPolicyPolicyStatementConditionBooleanExpressionEvaluateAnalysis({
  /// ARN of the analyzer performing the analysis.
  required final pulumi.Input<String> analyzer,

  /// Result field returned in the analysis.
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
