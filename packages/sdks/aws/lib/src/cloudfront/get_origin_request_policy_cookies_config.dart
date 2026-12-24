// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_origin_request_policy_cookies_config_cookie.dart';

class const GetOriginRequestPolicyCookiesConfig({
  required final pulumi.Input<String> cookieBehavior,
  required final pulumi.Input<List<GetOriginRequestPolicyCookiesConfigCookie>>
  cookies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieBehavior': cookieBehavior,
      'cookies':
          pulumi.Input.mapInputValue<
            List<GetOriginRequestPolicyCookiesConfigCookie>,
            List<Map<String, dynamic>>
          >(
            cookies,
            (value) =>
                pulumi.Input.encodeList<
                  GetOriginRequestPolicyCookiesConfigCookie,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieBehavior: pulumi.decodeInput(
        map['cookieBehavior'],
        pulumi.decodeString,
      ),
      cookies: pulumi.decodeInput(
        map['cookies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOriginRequestPolicyCookiesConfigCookie.fromMap,
        ),
      ),
    );
  }
}
