// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CacheAccessPolicyAssignment resources.
class const CacheAccessPolicyAssignmentState({
  /// The name of the Access Policy to be assigned. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  final pulumi.Input<String?>? accessPolicyName,

  /// The name of the Redis Cache Access Policy Assignment. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  final pulumi.Input<String?>? name,

  /// The principal ID to be assigned the Access Policy. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  final pulumi.Input<String?>? objectId,

  /// The alias of the principal ID. User-friendly name for object ID. Also represents username for token based authentication. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  final pulumi.Input<String?>? objectIdAlias,

  /// The ID of the Redis Cache. Changing this forces a new Redis Cache Access Policy Assignment to be created.
  final pulumi.Input<String?>? redisCacheId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyName': ?accessPolicyName,
      'name': ?name,
      'objectId': ?objectId,
      'objectIdAlias': ?objectIdAlias,
      'redisCacheId': ?redisCacheId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyName: pulumi.decodeOptionalInput(
        map['accessPolicyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      objectIdAlias: pulumi.decodeOptionalInput(
        map['objectIdAlias'],
        pulumi.decodeString,
      ),
      redisCacheId: pulumi.decodeOptionalInput(
        map['redisCacheId'],
        pulumi.decodeString,
      ),
    );
  }
}
