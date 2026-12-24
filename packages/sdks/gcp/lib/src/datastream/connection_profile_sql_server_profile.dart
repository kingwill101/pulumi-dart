// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileSqlServerProfile({
  /// Database for the SQL Server connection.
  required final pulumi.Input<String> database,

  /// Hostname for the SQL Server connection.
  required final pulumi.Input<String> hostname,

  /// Password for the SQL Server connection.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// Port for the SQL Server connection.
  final pulumi.Input<int?>? port,

  /// A reference to a Secret Manager resource name storing the user's password.
  final pulumi.Input<String?>? secretManagerStoredPassword,

  /// Username for the SQL Server connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'hostname': hostname,
      'password': ?password,
      'port': ?port,
      'secretManagerStoredPassword': ?secretManagerStoredPassword,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      secretManagerStoredPassword: pulumi.decodeOptionalInput(
        map['secretManagerStoredPassword'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
