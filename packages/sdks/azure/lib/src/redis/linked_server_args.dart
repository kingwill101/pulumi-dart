// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_linked_server_linked_server_args_doc}
/// The set of arguments for LinkedServer.
/// {@endtemplate}
/// {@macro pulumi_redis_linked_server_linked_server_args_doc}
class const LinkedServerArgs({
  /// The ID of the linked Redis cache. Changing this forces a new Redis to be created.
  required final pulumi.Input<String> linkedRedisCacheId,

  /// The location of the linked Redis cache. Changing this forces a new Redis to be created.
  required final pulumi.Input<String> linkedRedisCacheLocation,

  /// The name of the Resource Group where the Redis caches exists. Changing this forces a new Redis to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The role of the linked Redis cache (eg "Secondary"). Changing this forces a new Redis to be created. Possible values are `Primary` and `Secondary`.
  required final pulumi.Input<String> serverRole,

  /// The name of Redis cache to link with. Changing this forces a new Redis to be created. (eg The primary role)
  required final pulumi.Input<String> targetRedisCacheName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedRedisCacheId': linkedRedisCacheId,
      'linkedRedisCacheLocation': linkedRedisCacheLocation,
      'resourceGroupName': resourceGroupName,
      'serverRole': serverRole,
      'targetRedisCacheName': targetRedisCacheName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedRedisCacheId: pulumi.decodeInput(
        map['linkedRedisCacheId'],
        pulumi.decodeString,
      ),
      linkedRedisCacheLocation: pulumi.decodeInput(
        map['linkedRedisCacheLocation'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverRole: pulumi.decodeInput(map['serverRole'], pulumi.decodeString),
      targetRedisCacheName: pulumi.decodeInput(
        map['targetRedisCacheName'],
        pulumi.decodeString,
      ),
    );
  }
}
