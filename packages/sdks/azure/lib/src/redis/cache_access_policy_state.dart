// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CacheAccessPolicy resources.
class const CacheAccessPolicyState({
  /// The name of the Redis Cache Access Policy. Changing this forces a new Redis Cache Access Policy to be created.
  final pulumi.Input<String?>? name,

  /// Permissions that are going to be assigned to this Redis Cache Access Policy.
  final pulumi.Input<String?>? permissions,

  /// The ID of the Redis Cache. Changing this forces a new Redis Cache Access Policy to be created.
  final pulumi.Input<String?>? redisCacheId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'permissions': ?permissions,
      'redisCacheId': ?redisCacheId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        pulumi.decodeString,
      ),
      redisCacheId: pulumi.decodeOptionalInput(
        map['redisCacheId'],
        pulumi.decodeString,
      ),
    );
  }
}
