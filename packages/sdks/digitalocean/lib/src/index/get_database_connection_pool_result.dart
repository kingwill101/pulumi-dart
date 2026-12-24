// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabaseConnectionPool.
class const GetDatabaseConnectionPoolResult({
  final String? clusterId,

  /// Name of the connection pool's default database.
  final String? dbName,

  /// Connection pool hostname.
  final String? host,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The transaction mode for the connection pool.
  final String? mode,
  final String? name,

  /// Password for the connection pool's default user.
  final String? password,

  /// Network port that the connection pool is listening on.
  final int? port,

  /// Same as `host`, but only accessible from resources within the account and in the same region.
  final String? privateHost,

  /// Same as `uri`, but only accessible from resources within the account and in the same region.
  final String? privateUri,

  /// Size of the connection pool.
  final int? size,

  /// The full URI for connecting to the database connection pool.
  final String? uri,

  /// Username for the connection pool's default user.
  final String? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'dbName': ?dbName,
      'host': ?host,
      'id': ?id,
      'mode': ?mode,
      'name': ?name,
      'password': ?password,
      'port': ?port,
      'privateHost': ?privateHost,
      'privateUri': ?privateUri,
      'size': ?size,
      'uri': ?uri,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      dbName: pulumi.decodeOptional(map['dbName'], pulumi.decodeString),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      privateHost: pulumi.decodeOptional(
        map['privateHost'],
        pulumi.decodeString,
      ),
      privateUri: pulumi.decodeOptional(map['privateUri'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
      user: pulumi.decodeOptional(map['user'], pulumi.decodeString),
    );
  }
}
