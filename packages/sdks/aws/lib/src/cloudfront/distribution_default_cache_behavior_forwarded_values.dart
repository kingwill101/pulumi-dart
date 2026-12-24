// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_default_cache_behavior_forwarded_values_cookies.dart';

class const DistributionDefaultCacheBehaviorForwardedValues({
  /// The forwarded values cookies that specifies how CloudFront handles cookies (maximum one).
  required final pulumi.Input<
    DistributionDefaultCacheBehaviorForwardedValuesCookies
  >
  cookies,

  /// Headers, if any, that you want CloudFront to vary upon for this cache behavior. Specify `*` to include all headers.
  final pulumi.Input<List<String>?>? headers,

  /// Indicates whether you want CloudFront to forward query strings to the origin that is associated with this cache behavior.
  required final pulumi.Input<bool> queryString,

  /// When specified, along with a value of `true` for `queryString`, all query strings are forwarded, however only the query string keys listed in this argument are cached. When omitted with a value of `true` for `queryString`, all query string keys are cached.
  final pulumi.Input<List<String>?>? queryStringCacheKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookies':
          pulumi.Input.mapInputValue<
            DistributionDefaultCacheBehaviorForwardedValuesCookies,
            Map<String, dynamic>
          >(cookies, (value) => value.toMap()),
      'headers': ?headers,
      'queryString': queryString,
      'queryStringCacheKeys': ?queryStringCacheKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookies: pulumi.decodeObjectInput(
        map['cookies'],
        DistributionDefaultCacheBehaviorForwardedValuesCookies.fromMap,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryString: pulumi.decodeInput(map['queryString'], pulumi.decodeBool),
      queryStringCacheKeys: pulumi.decodeOptionalInput(
        map['queryStringCacheKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
