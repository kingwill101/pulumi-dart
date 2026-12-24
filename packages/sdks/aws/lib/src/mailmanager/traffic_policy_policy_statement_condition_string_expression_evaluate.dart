// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement_condition_string_expression_evaluate_analysis.dart';

class const TrafficPolicyPolicyStatementConditionStringExpressionEvaluate({
  /// Analysis result to evaluate. See `policy_statement.condition.string_expression.evaluate.analysis` Block below.
  final pulumi.Input<
    TrafficPolicyPolicyStatementConditionStringExpressionEvaluateAnalysis?
  >?
  analysis,
  final pulumi.Input<String?>? attribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysis':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionStringExpressionEvaluateAnalysis,
            Map<String, dynamic>
          >(analysis, (value) => value.toMap()),
      'attribute': ?attribute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysis: pulumi.decodeOptionalObjectInput(
        map['analysis'],
        TrafficPolicyPolicyStatementConditionStringExpressionEvaluateAnalysis
            .fromMap,
      ),
      attribute: pulumi.decodeOptionalInput(
        map['attribute'],
        pulumi.decodeString,
      ),
    );
  }
}
