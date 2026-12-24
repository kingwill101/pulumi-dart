// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnterpriseDatabase.
class const GetEnterpriseDatabaseResult({
  /// The Redis Enterprise Cluster ID that is hosting the Redis Enterprise Database.
  final String? clusterId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Linked Database Group Nickname for the Redis Enterprise Database instance.
  final String? linkedDatabaseGroupNickname,

  /// The Linked Database list for the Redis Enterprise Database instance.
  final List<String>? linkedDatabaseIds,

  /// The Redis Enterprise Database name.
  final String? name,

  /// The Primary Access Key for the Redis Enterprise Database instance.
  final String? primaryAccessKey,

  /// The Secondary Access Key for the Redis Enterprise Database instance.
  final String? secondaryAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'id': ?id,
      'linkedDatabaseGroupNickname': ?linkedDatabaseGroupNickname,
      'linkedDatabaseIds': ?linkedDatabaseIds,
      'name': ?name,
      'primaryAccessKey': ?primaryAccessKey,
      'secondaryAccessKey': ?secondaryAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linkedDatabaseGroupNickname: pulumi.decodeOptional(
        map['linkedDatabaseGroupNickname'],
        pulumi.decodeString,
      ),
      linkedDatabaseIds: pulumi.decodeOptional(
        map['linkedDatabaseIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryAccessKey: pulumi.decodeOptional(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptional(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
