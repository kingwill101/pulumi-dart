// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_byte_match_statement_field_to_match.dart';
import 'web_acl_rule_statement_byte_match_statement_text_transformation.dart';

class const WebAclRuleStatementByteMatchStatement({
  /// Part of the web request that you want WAF to inspect. See Field to Match below.
  final pulumi.Input<WebAclRuleStatementByteMatchStatementFieldToMatch?>?
  fieldToMatch,

  /// Area within the portion of the web request that you want WAF to search for `searchString`. Valid values: `EXACTLY`, `STARTS_WITH`, `ENDS_WITH`, `CONTAINS`, `CONTAINS_WORD`.
  required final pulumi.Input<String> positionalConstraint,

  /// String value to search for within the request (1-200 characters).
  required final pulumi.Input<String> searchString,

  /// Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. See Text Transformation below.
  final pulumi.Input<
    List<WebAclRuleStatementByteMatchStatementTextTransformation>?
  >?
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementByteMatchStatementFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'positionalConstraint': positionalConstraint,
      'searchString': searchString,
      'textTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRuleStatementByteMatchStatementTextTransformation>,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementByteMatchStatementTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeOptionalObjectInput(
        map['fieldToMatch'],
        WebAclRuleStatementByteMatchStatementFieldToMatch.fromMap,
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
          WebAclRuleStatementByteMatchStatementTextTransformation.fromMap,
        ),
      ),
    );
  }
}
