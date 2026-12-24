// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_policy_parameters_in_cache_key_and_forwarded_to_origin_cookies_config.dart';
import 'cache_policy_parameters_in_cache_key_and_forwarded_to_origin_headers_config.dart';
import 'cache_policy_parameters_in_cache_key_and_forwarded_to_origin_query_strings_config.dart';

class const CachePolicyParametersInCacheKeyAndForwardedToOrigin({
  /// Whether any cookies in viewer requests are included in the cache key and automatically included in requests that CloudFront sends to the origin. See Cookies Config for more information.
  required final pulumi.Input<
    CachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig
  >
  cookiesConfig,

  /// Flag determines whether the Accept-Encoding HTTP header is included in the cache key and in requests that CloudFront sends to the origin.
  final pulumi.Input<bool?>? enableAcceptEncodingBrotli,

  /// Whether the Accept-Encoding HTTP header is included in the cache key and in requests sent to the origin by CloudFront.
  final pulumi.Input<bool?>? enableAcceptEncodingGzip,

  /// Whether any HTTP headers are included in the cache key and automatically included in requests that CloudFront sends to the origin. See Headers Config for more information.
  required final pulumi.Input<
    CachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig
  >
  headersConfig,

  /// Whether any URL query strings in viewer requests are included in the cache key. It also automatically includes these query strings in requests that CloudFront sends to the origin. Please refer to the Query String Config for more information.
  required final pulumi.Input<
    CachePolicyParametersInCacheKeyAndForwardedToOriginQueryStringsConfig
  >
  queryStringsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookiesConfig':
          pulumi.Input.mapInputValue<
            CachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig,
            Map<String, dynamic>
          >(cookiesConfig, (value) => value.toMap()),
      'enableAcceptEncodingBrotli': ?enableAcceptEncodingBrotli,
      'enableAcceptEncodingGzip': ?enableAcceptEncodingGzip,
      'headersConfig':
          pulumi.Input.mapInputValue<
            CachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig,
            Map<String, dynamic>
          >(headersConfig, (value) => value.toMap()),
      'queryStringsConfig':
          pulumi.Input.mapInputValue<
            CachePolicyParametersInCacheKeyAndForwardedToOriginQueryStringsConfig,
            Map<String, dynamic>
          >(queryStringsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookiesConfig: pulumi.decodeObjectInput(
        map['cookiesConfig'],
        CachePolicyParametersInCacheKeyAndForwardedToOriginCookiesConfig
            .fromMap,
      ),
      enableAcceptEncodingBrotli: pulumi.decodeOptionalInput(
        map['enableAcceptEncodingBrotli'],
        pulumi.decodeBool,
      ),
      enableAcceptEncodingGzip: pulumi.decodeOptionalInput(
        map['enableAcceptEncodingGzip'],
        pulumi.decodeBool,
      ),
      headersConfig: pulumi.decodeObjectInput(
        map['headersConfig'],
        CachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig
            .fromMap,
      ),
      queryStringsConfig: pulumi.decodeObjectInput(
        map['queryStringsConfig'],
        CachePolicyParametersInCacheKeyAndForwardedToOriginQueryStringsConfig
            .fromMap,
      ),
    );
  }
}
