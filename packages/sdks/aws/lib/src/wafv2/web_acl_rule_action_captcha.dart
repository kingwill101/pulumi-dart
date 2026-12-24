// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_action_captcha_custom_request_handling.dart';

class const WebAclRuleActionCaptcha({
  /// Custom request handling configuration. See Custom Request Handling below.
  final pulumi.Input<WebAclRuleActionCaptchaCustomRequestHandling?>?
  customRequestHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRequestHandling':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleActionCaptchaCustomRequestHandling,
            Map<String, dynamic>
          >(customRequestHandling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRequestHandling: pulumi.decodeOptionalObjectInput(
        map['customRequestHandling'],
        WebAclRuleActionCaptchaCustomRequestHandling.fromMap,
      ),
    );
  }
}
