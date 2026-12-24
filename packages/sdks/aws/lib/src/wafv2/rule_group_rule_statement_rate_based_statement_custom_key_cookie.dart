// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_custom_key_cookie_text_transformation.dart';

class const RuleGroupRuleStatementRateBasedStatementCustomKeyCookie({
  /// The name of the cookie to use.
  required final pulumi.Input<String> name,

  /// Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. They are used in rate-based rule statements, to transform request components before using them as custom aggregation keys. Atleast one transformation is required.  See Text Transformation above for details.
  required final pulumi.Input<
    List<
      RuleGroupRuleStatementRateBasedStatementCustomKeyCookieTextTransformation
    >
  >
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'textTransformations':
          pulumi.Input.mapInputValue<
            List<
              RuleGroupRuleStatementRateBasedStatementCustomKeyCookieTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRateBasedStatementCustomKeyCookieTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      textTransformations: pulumi.decodeInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRateBasedStatementCustomKeyCookieTextTransformation
              .fromMap,
        ),
      ),
    );
  }
}
