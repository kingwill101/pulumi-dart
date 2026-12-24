// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_policy_parameters_in_cache_key_and_forwarded_to_origin_headers_config_headers.dart';

class const CachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig({
  /// Whether any HTTP headers are included in the cache key and automatically included in requests that CloudFront sends to the origin. Valid values for `headerBehavior` are `none` and `whitelist`.
  final pulumi.Input<String?>? headerBehavior,

  /// Object contains a list of header names. See Items for more information.
  final pulumi.Input<
    CachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfigHeaders?
  >?
  headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerBehavior': ?headerBehavior,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            CachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfigHeaders,
            Map<String, dynamic>
          >(headers, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerBehavior: pulumi.decodeOptionalInput(
        map['headerBehavior'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalObjectInput(
        map['headers'],
        CachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfigHeaders
            .fromMap,
      ),
    );
  }
}
