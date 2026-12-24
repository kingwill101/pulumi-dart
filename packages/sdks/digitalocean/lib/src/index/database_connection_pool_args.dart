// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_connection_pool_database_connection_pool_args_doc}
/// The set of arguments for DatabaseConnectionPool.
/// {@endtemplate}
/// {@macro pulumi_index_database_connection_pool_database_connection_pool_args_doc}
class const DatabaseConnectionPoolArgs({
  /// The ID of the source database cluster. Note: This must be a PostgreSQL cluster.
  required final pulumi.Input<String> clusterId,

  /// The database for use with the connection pool.
  required final pulumi.Input<String> dbName,

  /// The PGBouncer transaction mode for the connection pool. The allowed values are session, transaction, and statement.
  required final pulumi.Input<String> mode,

  /// The name for the database connection pool.
  final pulumi.Input<String?>? name,

  /// The desired size of the PGBouncer connection pool.
  required final pulumi.Input<int> size,

  /// When `true`, `password`, `uri`, and `privateUri` are not stored in state. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipCredentials,

  /// The name of the database user for use with the connection pool. When excluded, all sessions connect to the database as the inbound user.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'dbName': dbName,
      'mode': mode,
      'name': ?name,
      'size': size,
      'skipCredentials': ?skipCredentials,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      dbName: pulumi.decodeInput(map['dbName'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      skipCredentials: pulumi.decodeOptionalInput(
        map['skipCredentials'],
        pulumi.decodeBool,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
