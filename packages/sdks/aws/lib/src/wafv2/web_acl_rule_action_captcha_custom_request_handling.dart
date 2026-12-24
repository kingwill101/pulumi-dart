// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_action_captcha_custom_request_handling_insert_header.dart';

class const WebAclRuleActionCaptchaCustomRequestHandling({
  /// Custom headers to insert into the request. See Insert Header below.
  final pulumi.Input<
    List<WebAclRuleActionCaptchaCustomRequestHandlingInsertHeader>?
  >?
  insertHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insertHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRuleActionCaptchaCustomRequestHandlingInsertHeader>,
            List<Map<String, dynamic>>
          >(
            insertHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleActionCaptchaCustomRequestHandlingInsertHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insertHeaders: pulumi.decodeOptionalInput(
        map['insertHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleActionCaptchaCustomRequestHandlingInsertHeader.fromMap,
        ),
      ),
    );
  }
}
