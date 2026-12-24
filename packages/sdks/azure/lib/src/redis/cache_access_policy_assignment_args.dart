// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_cache_access_policy_assignment_cache_access_policy_assignment_args_doc}
/// The set of arguments for CacheAccessPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_redis_cache_access_policy_assignment_cache_access_policy_assignment_args_doc}
class const CacheAccessPolicyAssignmentArgs({
  /// The name of the Access Policy to be assigned. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  required final pulumi.Input<String> accessPolicyName,

  /// The name of the Redis Cache Access Policy Assignment. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  final pulumi.Input<String?>? name,

  /// The principal ID to be assigned the Access Policy. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  required final pulumi.Input<String> objectId,

  /// The alias of the principal ID. User-friendly name for object ID. Also represents username for token based authentication. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  required final pulumi.Input<String> objectIdAlias,

  /// The ID of the Redis Cache. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  required final pulumi.Input<String> redisCacheId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyName': accessPolicyName,
      'name': ?name,
      'objectId': objectId,
      'objectIdAlias': objectIdAlias,
      'redisCacheId': redisCacheId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyName: pulumi.decodeInput(
        map['accessPolicyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      objectIdAlias: pulumi.decodeInput(
        map['objectIdAlias'],
        pulumi.decodeString,
      ),
      redisCacheId: pulumi.decodeInput(
        map['redisCacheId'],
        pulumi.decodeString,
      ),
    );
  }
}
