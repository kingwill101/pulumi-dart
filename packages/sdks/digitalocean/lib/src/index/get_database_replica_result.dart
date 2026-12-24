// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabaseReplica.
class const GetDatabaseReplicaResult({
  final String? clusterId,

  /// Name of the replica's default database.
  final String? database,

  /// Database replica's hostname.
  final String? host,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Password for the replica's default user.
  final String? password,

  /// Network port that the database replica is listening on.
  final int? port,

  /// Same as `host`, but only accessible from resources within the account and in the same region.
  final String? privateHost,
  final String? privateNetworkUuid,

  /// Same as `uri`, but only accessible from resources within the account and in the same region.
  final String? privateUri,
  final String? region,
  final String? storageSizeMib,

  /// A list of tag names to be applied to the database replica.
  final List<String>? tags,

  /// The full URI for connecting to the database replica.
  final String? uri,

  /// Username for the replica's default user.
  final String? user,

  /// The UUID of the database replica.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'database': ?database,
      'host': ?host,
      'id': ?id,
      'name': ?name,
      'password': ?password,
      'port': ?port,
      'privateHost': ?privateHost,
      'privateNetworkUuid': ?privateNetworkUuid,
      'privateUri': ?privateUri,
      'region': ?region,
      'storageSizeMib': ?storageSizeMib,
      'tags': ?tags,
      'uri': ?uri,
      'user': ?user,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      database: pulumi.decodeOptional(map['database'], pulumi.decodeString),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      privateHost: pulumi.decodeOptional(
        map['privateHost'],
        pulumi.decodeString,
      ),
      privateNetworkUuid: pulumi.decodeOptional(
        map['privateNetworkUuid'],
        pulumi.decodeString,
      ),
      privateUri: pulumi.decodeOptional(map['privateUri'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      storageSizeMib: pulumi.decodeOptional(
        map['storageSizeMib'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
      user: pulumi.decodeOptional(map['user'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
