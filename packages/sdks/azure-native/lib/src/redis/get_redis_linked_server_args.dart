// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_get_redis_linked_server_args_doc}
/// Arguments for getRedisLinkedServer.
/// {@endtemplate}
/// {@macro pulumi_redis_get_redis_linked_server_args_doc}
class const GetRedisLinkedServerArgs({
  /// The name of the linked server.
  required final pulumi.Input<String> linkedServerName,

  /// The name of the redis cache.
  required final pulumi.Input<String> name,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedServerName': linkedServerName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedServerName: pulumi.decodeInput(
        map['linkedServerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
