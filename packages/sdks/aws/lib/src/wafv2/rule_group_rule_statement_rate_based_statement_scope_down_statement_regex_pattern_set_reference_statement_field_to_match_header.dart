// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_regex_pattern_set_reference_statement_field_to_match_header_match_pattern.dart';

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchHeader({
  /// Filter to use to identify the subset of headers to inspect in a web request. See `headers.match_pattern` Block below for details.
  required final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchHeaderMatchPattern
  >
  matchPattern,

  /// Parts of the headers to inspect with the rule inspection criteria. If you specify `All`, AWS WAF inspects both keys and values. Valid values include the following: `ALL`, `Key`, `Value`.
  required final pulumi.Input<String> matchScope,

  /// Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: `CONTINUE`, `MATCH`, `NO_MATCH`. See the AWS [documentation](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-oversize-handling.html) for more information.
  required final pulumi.Input<String> oversizeHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchPattern':
          pulumi.Input.mapInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchHeaderMatchPattern,
            Map<String, dynamic>
          >(matchPattern, (value) => value.toMap()),
      'matchScope': matchScope,
      'oversizeHandling': oversizeHandling,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchPattern: pulumi.decodeObjectInput(
        map['matchPattern'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchHeaderMatchPattern
            .fromMap,
      ),
      matchScope: pulumi.decodeInput(map['matchScope'], pulumi.decodeString),
      oversizeHandling: pulumi.decodeInput(
        map['oversizeHandling'],
        pulumi.decodeString,
      ),
    );
  }
}
