// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatabaseConnectionPool resources.
class DatabaseConnectionPoolState {
  /// The ID of the source database cluster. Note: This must be a PostgreSQL cluster.
  final pulumi.Input<String?>? clusterId;
  /// The database for use with the connection pool.
  final pulumi.Input<String?>? dbName;
  /// The hostname used to connect to the database connection pool.
  final pulumi.Input<String?>? host;
  /// The PGBouncer transaction mode for the connection pool. The allowed values are session, transaction, and statement.
  final pulumi.Input<String?>? mode;
  /// The name for the database connection pool.
  final pulumi.Input<String?>? name;
  /// Password for the connection pool's user.
  final pulumi.Input<String?>? password;
  /// Network port that the database connection pool is listening on.
  final pulumi.Input<int?>? port;
  /// Same as `host`, but only accessible from resources within the account and in the same region.
  final pulumi.Input<String?>? privateHost;
  /// Same as `uri`, but only accessible from resources within the account and in the same region.
  final pulumi.Input<String?>? privateUri;
  /// The desired size of the PGBouncer connection pool.
  final pulumi.Input<int?>? size;
  /// When `true`, `password`, `uri`, and `privateUri` are not stored in state. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipCredentials;
  /// The full URI for connecting to the database connection pool.
  final pulumi.Input<String?>? uri;
  /// The name of the database user for use with the connection pool. When excluded, all sessions connect to the database as the inbound user.
  final pulumi.Input<String?>? user;

  /// Creates a new [DatabaseConnectionPoolState].
  /// [clusterId] The ID of the source database cluster. Note: This must be a PostgreSQL cluster.
  /// [dbName] The database for use with the connection pool.
  /// [host] The hostname used to connect to the database connection pool.
  /// [mode] The PGBouncer transaction mode for the connection pool. The allowed values are session, transaction, and statement.
  /// [name] The name for the database connection pool.
  /// [password] Password for the connection pool's user.
  /// [port] Network port that the database connection pool is listening on.
  /// [privateHost] Same as `host`, but only accessible from resources within the account and in the same region.
  /// [privateUri] Same as `uri`, but only accessible from resources within the account and in the same region.
  /// [size] The desired size of the PGBouncer connection pool.
  /// [skipCredentials] When `true`, `password`, `uri`, and `privateUri` are not stored in state. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  /// [uri] The full URI for connecting to the database connection pool.
  /// [user] The name of the database user for use with the connection pool. When excluded, all sessions connect to the database as the inbound user.
  const DatabaseConnectionPoolState({
    this.clusterId,
    this.dbName,
    this.host,
    this.mode,
    this.name,
    this.password,
    this.port,
    this.privateHost,
    this.privateUri,
    this.size,
    this.skipCredentials,
    this.uri,
    this.user,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'dbName': ?dbName,
      'host': ?host,
      'mode': ?mode,
      'name': ?name,
      'password': ?password,
      'port': ?port,
      'privateHost': ?privateHost,
      'privateUri': ?privateUri,
      'size': ?size,
      'skipCredentials': ?skipCredentials,
      'uri': ?uri,
      'user': ?user,
    };
  }

  factory DatabaseConnectionPoolState.fromMap(Map<String, dynamic> map) {
    return DatabaseConnectionPoolState(
      clusterId: (() { final guardedValue = map['clusterId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      dbName: (() { final guardedValue = map['dbName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      host: (() { final guardedValue = map['host']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      mode: (() { final guardedValue = map['mode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      password: (() { final guardedValue = map['password']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      port: (() { final guardedValue = map['port']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      privateHost: (() { final guardedValue = map['privateHost']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      privateUri: (() { final guardedValue = map['privateUri']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      size: (() { final guardedValue = map['size']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      skipCredentials: (() { final guardedValue = map['skipCredentials']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      uri: (() { final guardedValue = map['uri']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      user: (() { final guardedValue = map['user']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
