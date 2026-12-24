// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LinkedServer resources.
class const LinkedServerState({
  /// The geo-replicated primary hostname for this linked server.
  final pulumi.Input<String?>? geoReplicatedPrimaryHostName,

  /// The ID of the linked Redis cache. Changing this forces a new Redis to be created.
  final pulumi.Input<String?>? linkedRedisCacheId,

  /// The location of the linked Redis cache. Changing this forces a new Redis to be created.
  final pulumi.Input<String?>? linkedRedisCacheLocation,

  /// The name of the linked server.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Redis caches exists. Changing this forces a new Redis to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The role of the linked Redis cache (eg "Secondary"). Changing this forces a new Redis to be created. Possible values are `Primary` and `Secondary`.
  final pulumi.Input<String?>? serverRole,

  /// The name of Redis cache to link with. Changing this forces a new Redis to be created. (eg The primary role)
  final pulumi.Input<String?>? targetRedisCacheName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoReplicatedPrimaryHostName': ?geoReplicatedPrimaryHostName,
      'linkedRedisCacheId': ?linkedRedisCacheId,
      'linkedRedisCacheLocation': ?linkedRedisCacheLocation,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'serverRole': ?serverRole,
      'targetRedisCacheName': ?targetRedisCacheName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoReplicatedPrimaryHostName: pulumi.decodeOptionalInput(
        map['geoReplicatedPrimaryHostName'],
        pulumi.decodeString,
      ),
      linkedRedisCacheId: pulumi.decodeOptionalInput(
        map['linkedRedisCacheId'],
        pulumi.decodeString,
      ),
      linkedRedisCacheLocation: pulumi.decodeOptionalInput(
        map['linkedRedisCacheLocation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverRole: pulumi.decodeOptionalInput(
        map['serverRole'],
        pulumi.decodeString,
      ),
      targetRedisCacheName: pulumi.decodeOptionalInput(
        map['targetRedisCacheName'],
        pulumi.decodeString,
      ),
    );
  }
}
