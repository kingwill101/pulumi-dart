// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_request_policy_cookies_config_cookies.dart';

class const OriginRequestPolicyCookiesConfig({
  required final pulumi.Input<String> cookieBehavior,
  final pulumi.Input<OriginRequestPolicyCookiesConfigCookies?>? cookies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieBehavior': cookieBehavior,
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            OriginRequestPolicyCookiesConfigCookies,
            Map<String, dynamic>
          >(cookies, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieBehavior: pulumi.decodeInput(
        map['cookieBehavior'],
        pulumi.decodeString,
      ),
      cookies: pulumi.decodeOptionalObjectInput(
        map['cookies'],
        OriginRequestPolicyCookiesConfigCookies.fromMap,
      ),
    );
  }
}
