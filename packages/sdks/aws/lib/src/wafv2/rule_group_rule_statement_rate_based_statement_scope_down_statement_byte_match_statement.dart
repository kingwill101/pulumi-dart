// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_byte_match_statement_field_to_match.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_byte_match_statement_pre_parse_text_transformation.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_byte_match_statement_text_transformation.dart';

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatement({
  /// Part of a web request that you want AWS WAF to inspect. See Field to Match below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementFieldToMatch?
  >?
  fieldToMatch,

  /// Area within the portion of a web request that you want AWS WAF to search for `searchString`. Valid values include the following: `EXACTLY`, `STARTS_WITH`, `ENDS_WITH`, `CONTAINS`, `CONTAINS_WORD`. See the AWS [documentation](https://docs.aws.amazon.com/waf/latest/APIReference/API_ByteMatchStatement.html) for more information.
  required final pulumi.Input<String> positionalConstraint,

  /// Text transformations to apply to the raw query string before AWS WAF parses the string into individual query arguments, and before any `textTransformation` is applied. Supported only when `fieldToMatch` specifies `singleQueryArgument` or `allQueryArguments`. Maximum of 10. See Pre-Parse Text Transformation below for details.
  final pulumi.Input<
    List<
      RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementPreParseTextTransformation
    >?
  >?
  preParseTextTransformations,

  /// String value that you want AWS WAF to search for. AWS WAF searches only in the part of web requests that you designate for inspection in `fieldToMatch`. The maximum length of the value is 50 bytes.
  required final pulumi.Input<String> searchString,

  /// Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one required. See Text Transformation below for details.
  required final pulumi.Input<
    List<
      RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementTextTransformation
    >
  >
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'positionalConstraint': positionalConstraint,
      'preParseTextTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementPreParseTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            preParseTextTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementPreParseTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'searchString': searchString,
      'textTransformations':
          pulumi.Input.mapInputValue<
            List<
              RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeOptionalObjectInput(
        map['fieldToMatch'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementFieldToMatch
            .fromMap,
      ),
      positionalConstraint: pulumi.decodeInput(
        map['positionalConstraint'],
        pulumi.decodeString,
      ),
      preParseTextTransformations: pulumi.decodeOptionalInput(
        map['preParseTextTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementPreParseTextTransformation
              .fromMap,
        ),
      ),
      searchString: pulumi.decodeInput(
        map['searchString'],
        pulumi.decodeString,
      ),
      textTransformations: pulumi.decodeInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementTextTransformation
              .fromMap,
        ),
      ),
    );
  }
}
