// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_action_block_custom_response_response_header.dart';

class const WebAclRuleActionBlockCustomResponse({
  /// Key of a custom response body defined in the Web ACL.
  final pulumi.Input<String?>? customResponseBodyKey,

  /// HTTP status code to return (200-599).
  required final pulumi.Input<int> responseCode,

  /// Custom headers to include in the response. See Response Header below.
  final pulumi.Input<List<WebAclRuleActionBlockCustomResponseResponseHeader>?>?
  responseHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponseBodyKey': ?customResponseBodyKey,
      'responseCode': responseCode,
      'responseHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRuleActionBlockCustomResponseResponseHeader>,
            List<Map<String, dynamic>>
          >(
            responseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleActionBlockCustomResponseResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponseBodyKey: pulumi.decodeOptionalInput(
        map['customResponseBodyKey'],
        pulumi.decodeString,
      ),
      responseCode: pulumi.decodeInput(map['responseCode'], pulumi.decodeInt),
      responseHeaders: pulumi.decodeOptionalInput(
        map['responseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleActionBlockCustomResponseResponseHeader.fromMap,
        ),
      ),
    );
  }
}
