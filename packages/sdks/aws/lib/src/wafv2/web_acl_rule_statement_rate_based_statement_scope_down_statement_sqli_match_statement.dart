// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_sqli_match_statement_field_to_match.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_sqli_match_statement_text_transformation.dart';

class const WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatement({
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementFieldToMatch?
  >?
  fieldToMatch,

  /// Sensitivity level for detecting SQL injection attacks. Valid values: `HIGH`, `LOW`.
  final pulumi.Input<String?>? sensitivityLevel,
  final pulumi.Input<
    List<
      WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementTextTransformation
    >?
  >?
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'sensitivityLevel': ?sensitivityLevel,
      'textTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeOptionalObjectInput(
        map['fieldToMatch'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementFieldToMatch
            .fromMap,
      ),
      sensitivityLevel: pulumi.decodeOptionalInput(
        map['sensitivityLevel'],
        pulumi.decodeString,
      ),
      textTransformations: pulumi.decodeOptionalInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatementTextTransformation
              .fromMap,
        ),
      ),
    );
  }
}
