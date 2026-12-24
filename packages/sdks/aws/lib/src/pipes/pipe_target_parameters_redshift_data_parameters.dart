// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersRedshiftDataParameters({
  /// Name of the database. Required when authenticating using temporary credentials.
  required final pulumi.Input<String> database,

  /// Database user name. Required when authenticating using temporary credentials.
  final pulumi.Input<String?>? dbUser,

  /// Name or ARN of the secret that enables access to the database. Required when authenticating using Secrets Manager.
  final pulumi.Input<String?>? secretManagerArn,

  /// List of SQL statements text to run, each of maximum length of 100,000.
  required final pulumi.Input<List<String>> sqls,

  /// Name of the SQL statement. You can name the SQL statement when you create it to identify the query.
  final pulumi.Input<String?>? statementName,

  /// Whether to send an event back to EventBridge after the SQL statement runs.
  final pulumi.Input<bool?>? withEvent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'dbUser': ?dbUser,
      'secretManagerArn': ?secretManagerArn,
      'sqls': sqls,
      'statementName': ?statementName,
      'withEvent': ?withEvent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      dbUser: pulumi.decodeOptionalInput(map['dbUser'], pulumi.decodeString),
      secretManagerArn: pulumi.decodeOptionalInput(
        map['secretManagerArn'],
        pulumi.decodeString,
      ),
      sqls: pulumi.decodeInput(
        map['sqls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
