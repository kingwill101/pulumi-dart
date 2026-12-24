// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_scope_down_statement_size_constraint_statement_field_to_match.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_scope_down_statement_size_constraint_statement_text_transformation.dart';

class const WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementSizeConstraintStatement({
  /// Operator to use to compare the request part to the size setting. Valid values: `EQ`, `NE`, `LE`, `LT`, `GE`, `GT`.
  required final pulumi.Input<String> comparisonOperator,

  /// Part of the web request that you want WAF to inspect. See Field to Match below.
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementSizeConstraintStatementFieldToMatch?
  >?
  fieldToMatch,

  /// Size, in bytes, to compare to the request part, after any transformations.
  required final pulumi.Input<int> size,

  /// Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. See Text Transformation below.
  final pulumi.Input<
    List<
      WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementSizeConstraintStatementTextTransformation
    >?
  >?
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparisonOperator': comparisonOperator,
      'fieldToMatch':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementSizeConstraintStatementFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'size': size,
      'textTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementSizeConstraintStatementTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementSizeConstraintStatementTextTransformation,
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
        WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementSizeConstraintStatementFieldToMatch
            .fromMap,
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      textTransformations: pulumi.decodeOptionalInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementSizeConstraintStatementTextTransformation
              .fromMap,
        ),
      ),
    );
  }
}
