// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_custom_key_cookie_text_transformation.dart';

class const WebAclRuleStatementRateBasedStatementCustomKeyCookie({
  /// Name of the rule. Must be unique within the Web ACL.
  required final pulumi.Input<String> name,
  final pulumi.Input<
    List<
      WebAclRuleStatementRateBasedStatementCustomKeyCookieTextTransformation
    >?
  >?
  textTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'textTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementRateBasedStatementCustomKeyCookieTextTransformation
            >,
            List<Map<String, dynamic>>
          >(
            textTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementRateBasedStatementCustomKeyCookieTextTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      textTransformations: pulumi.decodeOptionalInput(
        map['textTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementRateBasedStatementCustomKeyCookieTextTransformation
              .fromMap,
        ),
      ),
    );
  }
}
