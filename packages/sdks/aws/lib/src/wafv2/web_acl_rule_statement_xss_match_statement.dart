// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_xss_match_statement_field_to_match.dart';
import 'web_acl_rule_statement_xss_match_statement_text_transformation.dart';

class const WebAclRuleStatementXssMatchStatement({
  final pulumi.Input<WebAclRuleStatementXssMatchStatementFieldToMatch?>?
  fieldToMatch,
  final pulumi.Input<
    List<WebAclRuleStatementXssMatchStatementTextTransformation>?
  >?
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementXssMatchStatementFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'textTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRuleStatementXssMatchStatementTextTransformation>,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementXssMatchStatementTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeOptionalObjectInput(
        map['fieldToMatch'],
        WebAclRuleStatementXssMatchStatementFieldToMatch.fromMap,
      ),
      textTransformations: pulumi.decodeOptionalInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementXssMatchStatementTextTransformation.fromMap,
        ),
      ),
    );
  }
}
