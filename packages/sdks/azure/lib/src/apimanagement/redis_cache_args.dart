// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_redis_cache_redis_cache_args_doc}
/// The set of arguments for RedisCache.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_redis_cache_redis_cache_args_doc}
class const RedisCacheArgs({
  /// The resource ID of the API Management Service from which to create this external cache. Changing this forces a new API Management Redis Cache to be created.
  required final pulumi.Input<String> apiManagementId,

  /// The location where to use cache from. Possible values are `default` and valid Azure regions. Defaults to `default`.
  final pulumi.Input<String?>? cacheLocation,

  /// The connection string to the Cache for Redis.
  required final pulumi.Input<String> connectionString,

  /// The description of the API Management Redis Cache.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this API Management Redis Cache. Changing this forces a new API Management Redis Cache to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the Cache for Redis.
  final pulumi.Input<String?>? redisCacheId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'cacheLocation': ?cacheLocation,
      'connectionString': connectionString,
      'description': ?description,
      'name': ?name,
      'redisCacheId': ?redisCacheId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      cacheLocation: pulumi.decodeOptionalInput(
        map['cacheLocation'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      redisCacheId: pulumi.decodeOptionalInput(
        map['redisCacheId'],
        pulumi.decodeString,
      ),
    );
  }
}
