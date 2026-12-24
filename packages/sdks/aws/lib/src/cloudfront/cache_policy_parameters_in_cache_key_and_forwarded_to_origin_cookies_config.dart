// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_policy_parameters_in_cache_key_and_forwarded_to_origin_cookies_config_cookies.dart';

class const CachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig({
  /// Whether any cookies in viewer requests are included in the cache key and automatically included in requests that CloudFront sends to the origin. Valid values for `cookieBehavior` are `none`, `whitelist`, `allExcept`, and `all`.
  required final pulumi.Input<String> cookieBehavior,

  /// Object that contains a list of cookie names. See Items for more information.
  final pulumi.Input<
    CachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfigCookies?
  >?
  cookies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieBehavior': cookieBehavior,
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            CachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfigCookies,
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
        CachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfigCookies
            .fromMap,
      ),
    );
  }
}
