// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_set_rule_condition_boolean_expression_evaluate_analysis.dart';
import 'rule_set_rule_condition_boolean_expression_evaluate_is_in_address_list.dart';

class const RuleSetRuleConditionBooleanExpressionEvaluate({
  /// Add On result to evaluate. See `analysis` Block.
  final pulumi.Input<RuleSetRuleConditionBooleanExpressionEvaluateAnalysis?>?
  analysis,

  /// Email authentication attribute to evaluate. Valid values are `SPF` and `DKIM`.
  final pulumi.Input<String?>? attribute,

  /// Address-list membership expression.
  final pulumi.Input<
    RuleSetRuleConditionBooleanExpressionEvaluateIsInAddressList?
  >?
  isInAddressList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysis':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionBooleanExpressionEvaluateAnalysis,
            Map<String, dynamic>
          >(analysis, (value) => value.toMap()),
      'attribute': ?attribute,
      'isInAddressList':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionBooleanExpressionEvaluateIsInAddressList,
            Map<String, dynamic>
          >(isInAddressList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysis: pulumi.decodeOptionalObjectInput(
        map['analysis'],
        RuleSetRuleConditionBooleanExpressionEvaluateAnalysis.fromMap,
      ),
      attribute: pulumi.decodeOptionalInput(
        map['attribute'],
        pulumi.decodeString,
      ),
      isInAddressList: pulumi.decodeOptionalObjectInput(
        map['isInAddressList'],
        RuleSetRuleConditionBooleanExpressionEvaluateIsInAddressList.fromMap,
      ),
    );
  }
}
