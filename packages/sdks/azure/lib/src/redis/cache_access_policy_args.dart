// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_cache_access_policy_cache_access_policy_args_doc}
/// The set of arguments for CacheAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_redis_cache_access_policy_cache_access_policy_args_doc}
class const CacheAccessPolicyArgs({
  /// The name of the Redis Cache Access Policy. Changing this forces a new Redis Cache Access Policy to be created.
  final pulumi.Input<String?>? name,

  /// Permissions that are going to be assigned to this Redis Cache Access Policy.
  required final pulumi.Input<String> permissions,

  /// The ID of the Redis Cache. Changing this forces a new Redis Cache Access Policy to be created.
  required final pulumi.Input<String> redisCacheId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'permissions': permissions,
      'redisCacheId': redisCacheId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      redisCacheId: pulumi.decodeInput(
        map['redisCacheId'],
        pulumi.decodeString,
      ),
    );
  }
}
