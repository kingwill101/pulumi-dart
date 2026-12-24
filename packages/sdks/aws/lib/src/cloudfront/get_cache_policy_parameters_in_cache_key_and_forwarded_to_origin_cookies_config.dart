// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cache_policy_parameters_in_cache_key_and_forwarded_to_origin_cookies_config_cookie.dart';

class const GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig({
  /// Determines whether any cookies in viewer requests are included in the cache key and automatically included in requests that CloudFront sends to the origin. Valid values are `none`, `whitelist`, `allExcept`, `all`.
  required final pulumi.Input<String> cookieBehavior,

  /// Object that contains a list of cookie names. See Items for more information.
  required final pulumi.Input<
    List<
      GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfigCookie
    >
  >
  cookies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieBehavior': cookieBehavior,
      'cookies':
          pulumi.Input.mapInputValue<
            List<
              GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfigCookie
            >,
            List<Map<String, dynamic>>
          >(
            cookies,
            (value) =>
                pulumi.Input.encodeList<
                  GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfigCookie,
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
          GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfigCookie
              .fromMap,
        ),
      ),
    );
  }
}
