// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_set_rule_condition_verdict_expression_evaluate_analysis.dart';

class const RuleSetRuleConditionVerdictExpressionEvaluate({
  /// Add On result to evaluate. See `analysis` Block.
  final pulumi.Input<RuleSetRuleConditionVerdictExpressionEvaluateAnalysis?>?
  analysis,

  /// Email authentication attribute to evaluate. Valid values are `SPF` and `DKIM`.
  final pulumi.Input<String?>? attribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysis':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionVerdictExpressionEvaluateAnalysis,
            Map<String, dynamic>
          >(analysis, (value) => value.toMap()),
      'attribute': ?attribute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysis: pulumi.decodeOptionalObjectInput(
        map['analysis'],
        RuleSetRuleConditionVerdictExpressionEvaluateAnalysis.fromMap,
      ),
      attribute: pulumi.decodeOptionalInput(
        map['attribute'],
        pulumi.decodeString,
      ),
    );
  }
}
