// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appsync_api_cache_api_cache_args_doc}
/// The set of arguments for ApiCache.
/// {@endtemplate}
/// {@macro pulumi_appsync_api_cache_api_cache_args_doc}
class const ApiCacheArgs({
  /// Caching behavior. Valid values are `FULL_REQUEST_CACHING` and `PER_RESOLVER_CACHING`.
  required final pulumi.Input<String> apiCachingBehavior,

  /// GraphQL API ID.
  required final pulumi.Input<String> apiId,

  /// At-rest encryption flag for cache. You cannot update this setting after creation.
  final pulumi.Input<bool?>? atRestEncryptionEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Transit encryption flag when connecting to cache. You cannot update this setting after creation.
  final pulumi.Input<bool?>? transitEncryptionEnabled,

  /// TTL in seconds for cache entries.
  required final pulumi.Input<int> ttl,

  /// Cache instance type. Valid values are `SMALL`, `MEDIUM`, `LARGE`, `XLARGE`, `LARGE_2X`, `LARGE_4X`, `LARGE_8X`, `LARGE_12X`, `T2_SMALL`, `T2_MEDIUM`, `R4_LARGE`, `R4_XLARGE`, `R4_2XLARGE`, `R4_4XLARGE`, `R4_8XLARGE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiCachingBehavior': apiCachingBehavior,
      'apiId': apiId,
      'atRestEncryptionEnabled': ?atRestEncryptionEnabled,
      'region': ?region,
      'transitEncryptionEnabled': ?transitEncryptionEnabled,
      'ttl': ttl,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiCachingBehavior: pulumi.decodeInput(
        map['apiCachingBehavior'],
        pulumi.decodeString,
      ),
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      atRestEncryptionEnabled: pulumi.decodeOptionalInput(
        map['atRestEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transitEncryptionEnabled: pulumi.decodeOptionalInput(
        map['transitEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
