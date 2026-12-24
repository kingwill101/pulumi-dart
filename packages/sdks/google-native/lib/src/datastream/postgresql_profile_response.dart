// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PostgreSQL database profile.
class const PostgresqlProfileResponse({
  /// Database for the PostgreSQL connection.
  required final pulumi.Input<String> database,

  /// Hostname for the PostgreSQL connection.
  required final pulumi.Input<String> hostname,

  /// Password for the PostgreSQL connection.
  required final pulumi.Input<String> password,

  /// Port for the PostgreSQL connection, default value is 5432.
  required final pulumi.Input<int> port,

  /// Username for the PostgreSQL connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'hostname': hostname,
      'password': password,
      'port': port,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
