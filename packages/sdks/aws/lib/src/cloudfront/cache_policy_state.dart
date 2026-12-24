// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_policy_parameters_in_cache_key_and_forwarded_to_origin.dart';

/// Input properties used for looking up and filtering CachePolicy resources.
class const CachePolicyState({
  /// The cache policy ARN.
  final pulumi.Input<String?>? arn,

  /// Description for the cache policy.
  final pulumi.Input<String?>? comment,

  /// Amount of time, in seconds, that objects are allowed to remain in the CloudFront cache before CloudFront sends a new request to the origin server to check if the object has been updated.
  final pulumi.Input<int?>? defaultTtl,

  /// Current version of the cache policy.
  final pulumi.Input<String?>? etag,

  /// Maximum amount of time, in seconds, that objects stay in the CloudFront cache before CloudFront sends another request to the origin to see if the object has been updated.
  final pulumi.Input<int?>? maxTtl,

  /// Minimum amount of time, in seconds, that objects should remain in the CloudFront cache before a new request is sent to the origin to check for updates.
  final pulumi.Input<int?>? minTtl,

  /// Unique name used to identify the cache policy.
  final pulumi.Input<String?>? name,

  /// Configuration for including HTTP headers, cookies, and URL query strings in the cache key. For more information, refer to the Parameters In Cache Key And Forwarded To Origin section.
  final pulumi.Input<CachePolicyParametersInCacheKeyAndForwardedToOrigin?>?
  parametersInCacheKeyAndForwardedToOrigin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'comment': ?comment,
      'defaultTtl': ?defaultTtl,
      'etag': ?etag,
      'maxTtl': ?maxTtl,
      'minTtl': ?minTtl,
      'name': ?name,
      'parametersInCacheKeyAndForwardedToOrigin':
          ?pulumi.Input.mapOptionalInputValue<
            CachePolicyParametersInCacheKeyAndForwardedToOrigin,
            Map<String, dynamic>
          >(parametersInCacheKeyAndForwardedToOrigin, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeInt,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      maxTtl: pulumi.decodeOptionalInput(map['maxTtl'], pulumi.decodeInt),
      minTtl: pulumi.decodeOptionalInput(map['minTtl'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parametersInCacheKeyAndForwardedToOrigin: pulumi
          .decodeOptionalObjectInput(
            map['parametersInCacheKeyAndForwardedToOrigin'],
            CachePolicyParametersInCacheKeyAndForwardedToOrigin.fromMap,
          ),
    );
  }
}
