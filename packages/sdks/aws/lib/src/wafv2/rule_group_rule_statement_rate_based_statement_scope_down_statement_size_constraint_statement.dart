// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_size_constraint_statement_field_to_match.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_size_constraint_statement_pre_parse_text_transformation.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_size_constraint_statement_text_transformation.dart';

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatement({
  /// Operator to use to compare the request part to the size setting. Valid values include: `EQ`, `NE`, `LE`, `LT`, `GE`, or `GT`.
  required final pulumi.Input<String> comparisonOperator,

  /// Part of a web request that you want AWS WAF to inspect. See Field to Match below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementFieldToMatch?
  >?
  fieldToMatch,

  /// Text transformations to apply to the raw query string before AWS WAF parses the string into individual query arguments, and before any `textTransformation` is applied. Supported only when `fieldToMatch` specifies `singleQueryArgument` or `allQueryArguments`. Maximum of 10. See Pre-Parse Text Transformation below for details.
  final pulumi.Input<
    List<
      RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementPreParseTextTransformation
    >?
  >?
  preParseTextTransformations,

  /// Size, in bytes, to compare to the request part, after any transformations. Valid values are integers between 0 and 21474836480, inclusive.
  required final pulumi.Input<int> size,

  /// Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one required. See Text Transformation below for details.
  required final pulumi.Input<
    List<
      RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementTextTransformation
    >
  >
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparisonOperator': comparisonOperator,
      'fieldToMatch':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'preParseTextTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementPreParseTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            preParseTextTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementPreParseTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'size': size,
      'textTransformations':
          pulumi.Input.mapInputValue<
            List<
              RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparisonOperator: pulumi.decodeInput(
        map['comparisonOperator'],
        pulumi.decodeString,
      ),
      fieldToMatch: pulumi.decodeOptionalObjectInput(
        map['fieldToMatch'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementFieldToMatch
            .fromMap,
      ),
      preParseTextTransformations: pulumi.decodeOptionalInput(
        map['preParseTextTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementPreParseTextTransformation
              .fromMap,
        ),
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      textTransformations: pulumi.decodeInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatementTextTransformation
              .fromMap,
        ),
      ),
    );
  }
}
