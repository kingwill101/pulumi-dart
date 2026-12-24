// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventTargetRedshiftTarget({
  /// The name of the database.
  required final pulumi.Input<String> database,

  /// The database user name.
  final pulumi.Input<String?>? dbUser,

  /// The name or ARN of the secret that enables access to the database.
  final pulumi.Input<String?>? secretsManagerArn,

  /// The SQL statement text to run.
  final pulumi.Input<String?>? sql,

  /// The name of the SQL statement.
  final pulumi.Input<String?>? statementName,

  /// Indicates whether to send an event back to EventBridge after the SQL statement runs.
  final pulumi.Input<bool?>? withEvent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'dbUser': ?dbUser,
      'secretsManagerArn': ?secretsManagerArn,
      'sql': ?sql,
      'statementName': ?statementName,
      'withEvent': ?withEvent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      dbUser: pulumi.decodeOptionalInput(map['dbUser'], pulumi.decodeString),
      secretsManagerArn: pulumi.decodeOptionalInput(
        map['secretsManagerArn'],
        pulumi.decodeString,
      ),
      sql: pulumi.decodeOptionalInput(map['sql'], pulumi.decodeString),
      statementName: pulumi.decodeOptionalInput(
        map['statementName'],
        pulumi.decodeString,
      ),
      withEvent: pulumi.decodeOptionalInput(
        map['withEvent'],
        pulumi.decodeBool,
      ),
    );
  }
}
