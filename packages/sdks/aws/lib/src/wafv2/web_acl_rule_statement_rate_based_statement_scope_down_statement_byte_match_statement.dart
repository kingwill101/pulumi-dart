// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_byte_match_statement_field_to_match.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_byte_match_statement_text_transformation.dart';

class const WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatement({
  /// Part of the web request that you want WAF to inspect. See Field to Match below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementFieldToMatch?
  >?
  fieldToMatch,

  /// Area within the portion of the web request that you want WAF to search for `searchString`. Valid values: `EXACTLY`, `STARTS_WITH`, `ENDS_WITH`, `CONTAINS`, `CONTAINS_WORD`.
  required final pulumi.Input<String> positionalConstraint,

  /// String value to search for within the request (1-200 characters).
  required final pulumi.Input<String> searchString,

  /// Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. See Text Transformation below.
  final pulumi.Input<
    List<
      WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementTextTransformation
    >?
  >?
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'positionalConstraint': positionalConstraint,
      'searchString': searchString,
      'textTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeOptionalObjectInput(
        map['fieldToMatch'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementFieldToMatch
            .fromMap,
      ),
      positionalConstraint: pulumi.decodeInput(
        map['positionalConstraint'],
        pulumi.decodeString,
      ),
      searchString: pulumi.decodeInput(
        map['searchString'],
        pulumi.decodeString,
      ),
      textTransformations: pulumi.decodeOptionalInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatementTextTransformation
              .fromMap,
        ),
      ),
    );
  }
}
