// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_pattern_set_reference_statement_field_to_match_cookies_match_pattern.dart';

class const WebAclRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchCookies({
  /// Cookies to inspect. See Cookies Match Pattern below.
  final pulumi.Input<
    List<
      WebAclRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchCookiesMatchPattern
    >?
  >?
  matchPatterns,

  /// Parts of the cookies to inspect. Valid values: `ALL`, `KEY`, `VALUE`.
  required final pulumi.Input<String> matchScope,

  /// How to handle requests with cookies larger than the inspection limit. Valid values: `CONTINUE`, `MATCH`, `NO_MATCH`.
  required final pulumi.Input<String> oversizeHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchPatterns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchCookiesMatchPattern
            >,
            List<Map<String, dynamic>>
          >(
            matchPatterns,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchCookiesMatchPattern,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchScope': matchScope,
      'oversizeHandling': oversizeHandling,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchPatterns: pulumi.decodeOptionalInput(
        map['matchPatterns'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchCookiesMatchPattern
              .fromMap,
        ),
      ),
      matchScope: pulumi.decodeInput(map['matchScope'], pulumi.decodeString),
      oversizeHandling: pulumi.decodeInput(
        map['oversizeHandling'],
        pulumi.decodeString,
      ),
    );
  }
}
