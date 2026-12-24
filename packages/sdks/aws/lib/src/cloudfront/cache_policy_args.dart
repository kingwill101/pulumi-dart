// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_policy_parameters_in_cache_key_and_forwarded_to_origin.dart';

/// {@template pulumi_cloudfront_cache_policy_cache_policy_args_doc}
/// The set of arguments for CachePolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_cache_policy_cache_policy_args_doc}
class const CachePolicyArgs({
  /// Description for the cache policy.
  final pulumi.Input<String?>? comment,

  /// Amount of time, in seconds, that objects are allowed to remain in the CloudFront cache before CloudFront sends a new request to the origin server to check if the object has been updated.
  final pulumi.Input<int?>? defaultTtl,

  /// Maximum amount of time, in seconds, that objects stay in the CloudFront cache before CloudFront sends another request to the origin to see if the object has been updated.
  final pulumi.Input<int?>? maxTtl,

  /// Minimum amount of time, in seconds, that objects should remain in the CloudFront cache before a new request is sent to the origin to check for updates.
  final pulumi.Input<int?>? minTtl,

  /// Unique name used to identify the cache policy.
  final pulumi.Input<String?>? name,

  /// Configuration for including HTTP headers, cookies, and URL query strings in the cache key. For more information, refer to the Parameters In Cache Key And Forwarded To Origin section.
  required final pulumi.Input<
    CachePolicyParametersInCacheKeyAndForwardedToOrigin
  >
  parametersInCacheKeyAndForwardedToOrigin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'defaultTtl': ?defaultTtl,
      'maxTtl': ?maxTtl,
      'minTtl': ?minTtl,
      'name': ?name,
      'parametersInCacheKeyAndForwardedToOrigin':
          pulumi.Input.mapInputValue<
            CachePolicyParametersInCacheKeyAndForwardedToOrigin,
            Map<String, dynamic>
          >(parametersInCacheKeyAndForwardedToOrigin, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeInt,
      ),
      maxTtl: pulumi.decodeOptionalInput(map['maxTtl'], pulumi.decodeInt),
      minTtl: pulumi.decodeOptionalInput(map['minTtl'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parametersInCacheKeyAndForwardedToOrigin: pulumi.decodeObjectInput(
        map['parametersInCacheKeyAndForwardedToOrigin'],
        CachePolicyParametersInCacheKeyAndForwardedToOrigin.fromMap,
      ),
    );
  }
}
