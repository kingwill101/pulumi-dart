// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_role.dart';

/// {@template pulumi_redis_redis_linked_server_args_doc}
/// The set of arguments for RedisLinkedServer.
/// {@endtemplate}
/// {@macro pulumi_redis_redis_linked_server_args_doc}
class const RedisLinkedServerArgs({
  /// Fully qualified resourceId of the linked redis cache.
  required final pulumi.Input<String> linkedRedisCacheId,

  /// Location of the linked redis cache.
  required final pulumi.Input<String> linkedRedisCacheLocation,

  /// The name of the linked server that is being added to the Redis cache.
  final pulumi.Input<String?>? linkedServerName,

  /// The name of the Redis cache.
  required final pulumi.Input<String> name,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Role of the linked server.
  required final pulumi.Input<ReplicationRole> serverRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedRedisCacheId': linkedRedisCacheId,
      'linkedRedisCacheLocation': linkedRedisCacheLocation,
      'linkedServerName': ?linkedServerName,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'serverRole': pulumi.Input.mapInputValue<ReplicationRole, String>(
        serverRole,
        (value) => value.wireValue,
      ),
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
      linkedServerName: pulumi.decodeOptionalInput(
        map['linkedServerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverRole: pulumi.decodeEnumInput(
        map['serverRole'],
        ReplicationRole.fromValue,
      ),
    );
  }
}
