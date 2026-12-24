// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cache_policy_parameters_in_cache_key_and_forwarded_to_origin.dart';

/// Result data returned by getCachePolicy.
class const GetCachePolicyResult({
  /// The cache policy ARN.
  final String? arn,

  /// Comment to describe the cache policy.
  final String? comment,

  /// Default amount of time, in seconds, that you want objects to stay in the CloudFront cache before CloudFront sends another request to the origin to see if the object has been updated.
  final int? defaultTtl,

  /// Current version of the cache policy.
  final String? etag,
  final String? id,

  /// Maximum amount of time, in seconds, that objects stay in the CloudFront cache before CloudFront sends another request to the origin to see if the object has been updated.
  final int? maxTtl,

  /// Minimum amount of time, in seconds, that you want objects to stay in the CloudFront cache before CloudFront sends another request to the origin to see if the object has been updated.
  final int? minTtl,
  final String? name,

  /// The HTTP headers, cookies, and URL query strings to include in the cache key. See Parameters In Cache Key And Forwarded To Origin for more information.
  final List<GetCachePolicyParametersInCacheKeyAndForwardedToOrigin>?
  parametersInCacheKeyAndForwardedToOrigins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'comment': ?comment,
      'defaultTtl': ?defaultTtl,
      'etag': ?etag,
      'id': ?id,
      'maxTtl': ?maxTtl,
      'minTtl': ?minTtl,
      'name': ?name,
      'parametersInCacheKeyAndForwardedToOrigins':
          ?switch (parametersInCacheKeyAndForwardedToOrigins) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetCachePolicyParametersInCacheKeyAndForwardedToOrigin,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      defaultTtl: pulumi.decodeOptional(map['defaultTtl'], pulumi.decodeInt),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxTtl: pulumi.decodeOptional(map['maxTtl'], pulumi.decodeInt),
      minTtl: pulumi.decodeOptional(map['minTtl'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parametersInCacheKeyAndForwardedToOrigins: pulumi.decodeOptional(
        map['parametersInCacheKeyAndForwardedToOrigins'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCachePolicyParametersInCacheKeyAndForwardedToOrigin.fromMap,
        ),
      ),
    );
  }
}
