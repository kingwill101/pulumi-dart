// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cache_policy_parameters_in_cache_key_and_forwarded_to_origin_cookies_config.dart';
import 'get_cache_policy_parameters_in_cache_key_and_forwarded_to_origin_headers_config.dart';
import 'get_cache_policy_parameters_in_cache_key_and_forwarded_to_origin_query_strings_config.dart';

class const GetCachePolicyParametersInCacheKeyAndForwardedToOrigin({
  /// Object that determines whether any cookies in viewer requests (and if so, which cookies) are included in the cache key and automatically included in requests that CloudFront sends to the origin. See Cookies Config for more information.
  required final pulumi.Input<
    List<GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig>
  >
  cookiesConfigs,

  /// A flag that can affect whether the Accept-Encoding HTTP header is included in the cache key and included in requests that CloudFront sends to the origin.
  required final pulumi.Input<bool> enableAcceptEncodingBrotli,

  /// A flag that can affect whether the Accept-Encoding HTTP header is included in the cache key and included in requests that CloudFront sends to the origin.
  required final pulumi.Input<bool> enableAcceptEncodingGzip,

  /// Object that determines whether any HTTP headers (and if so, which headers) are included in the cache key and automatically included in requests that CloudFront sends to the origin. See Headers Config for more information.
  required final pulumi.Input<
    List<GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig>
  >
  headersConfigs,

  /// Object that determines whether any URL query strings in viewer requests (and if so, which query strings) are included in the cache key and automatically included in requests that CloudFront sends to the origin. See Query String Config for more information.
  required final pulumi.Input<
    List<
      GetCachePolicyParametersInCacheKeyAndForwardedToOriginQueryStringsConfig
    >
  >
  queryStringsConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookiesConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig
            >,
            List<Map<String, dynamic>>
          >(
            cookiesConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableAcceptEncodingBrotli': enableAcceptEncodingBrotli,
      'enableAcceptEncodingGzip': enableAcceptEncodingGzip,
      'headersConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig
            >,
            List<Map<String, dynamic>>
          >(
            headersConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryStringsConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetCachePolicyParametersInCacheKeyAndForwardedToOriginQueryStringsConfig
            >,
            List<Map<String, dynamic>>
          >(
            queryStringsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetCachePolicyParametersInCacheKeyAndForwardedToOriginQueryStringsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookiesConfigs: pulumi.decodeInput(
        map['cookiesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig
              .fromMap,
        ),
      ),
      enableAcceptEncodingBrotli: pulumi.decodeInput(
        map['enableAcceptEncodingBrotli'],
        pulumi.decodeBool,
      ),
      enableAcceptEncodingGzip: pulumi.decodeInput(
        map['enableAcceptEncodingGzip'],
        pulumi.decodeBool,
      ),
      headersConfigs: pulumi.decodeInput(
        map['headersConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig
              .fromMap,
        ),
      ),
      queryStringsConfigs: pulumi.decodeInput(
        map['queryStringsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCachePolicyParametersInCacheKeyAndForwardedToOriginQueryStringsConfig
              .fromMap,
        ),
      ),
    );
  }
}
