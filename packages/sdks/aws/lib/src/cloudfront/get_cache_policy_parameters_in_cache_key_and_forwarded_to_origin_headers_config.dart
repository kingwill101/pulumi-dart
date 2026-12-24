// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cache_policy_parameters_in_cache_key_and_forwarded_to_origin_headers_config_header.dart';

class const GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfig({
  /// Determines whether any HTTP headers are included in the cache key and automatically included in requests that CloudFront sends to the origin. Valid values are `none`, `whitelist`.
  required final pulumi.Input<String> headerBehavior,

  /// Object that contains a list of header names. See Items for more information.
  required final pulumi.Input<
    List<
      GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfigHeader
    >
  >
  headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerBehavior': headerBehavior,
      'headers':
          pulumi.Input.mapInputValue<
            List<
              GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfigHeader
            >,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfigHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerBehavior: pulumi.decodeInput(
        map['headerBehavior'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCachePolicyParametersInCacheKeyAndForwardedToOriginHeadersConfigHeader
              .fromMap,
        ),
      ),
    );
  }
}
