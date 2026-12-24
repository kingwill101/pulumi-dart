// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_sqli_match_statement_field_to_match.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_sqli_match_statement_pre_parse_text_transformation.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_sqli_match_statement_text_transformation.dart';

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatement({
  /// Part of a web request that you want AWS WAF to inspect. See Field to Match below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementFieldToMatch?
  >?
  fieldToMatch,

  /// Text transformations to apply to the raw query string before AWS WAF parses the string into individual query arguments, and before any `textTransformation` is applied. Supported only when `fieldToMatch` specifies `singleQueryArgument` or `allQueryArguments`. Maximum of 10. See Pre-Parse Text Transformation below for details.
  final pulumi.Input<
    List<
      RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementPreParseTextTransformation
    >?
  >?
  preParseTextTransformations,

  /// Sensitivity that you want AWS WAF to use to inspect for SQL injection attacks. Valid values include: `LOW`, `HIGH`.
  final pulumi.Input<String?>? sensitivityLevel,

  /// Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one required. See Text Transformation below for details.
  required final pulumi.Input<
    List<
      RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementTextTransformation
    >
  >
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'preParseTextTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementPreParseTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            preParseTextTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementPreParseTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sensitivityLevel': ?sensitivityLevel,
      'textTransformations':
          pulumi.Input.mapInputValue<
            List<
              RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeOptionalObjectInput(
        map['fieldToMatch'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementFieldToMatch
            .fromMap,
      ),
      preParseTextTransformations: pulumi.decodeOptionalInput(
        map['preParseTextTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementPreParseTextTransformation
              .fromMap,
        ),
      ),
      sensitivityLevel: pulumi.decodeOptionalInput(
        map['sensitivityLevel'],
        pulumi.decodeString,
      ),
      textTransformations: pulumi.decodeInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementTextTransformation
              .fromMap,
        ),
      ),
    );
  }
}
