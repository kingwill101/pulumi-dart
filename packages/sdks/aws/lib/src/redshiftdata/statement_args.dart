// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'statement_parameter.dart';

/// {@template pulumi_redshiftdata_statement_statement_args_doc}
/// The set of arguments for Statement.
/// {@endtemplate}
/// {@macro pulumi_redshiftdata_statement_statement_args_doc}
class const StatementArgs({
  /// The cluster identifier. This parameter is required when connecting to a cluster and authenticating using either Secrets Manager or temporary credentials.
  final pulumi.Input<String?>? clusterIdentifier,

  /// The name of the database.
  required final pulumi.Input<String> database,

  /// The database user name.
  final pulumi.Input<String?>? dbUser,
  final pulumi.Input<List<StatementParameter>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name or ARN of the secret that enables access to the database.
  final pulumi.Input<String?>? secretArn,

  /// The SQL statement text to run.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> sql,

  /// The name of the SQL statement. You can name the SQL statement when you create it to identify the query.
  final pulumi.Input<String?>? statementName,

  /// A value that indicates whether to send an event to the Amazon EventBridge event bus after the SQL statement runs.
  final pulumi.Input<bool?>? withEvent,

  /// The serverless workgroup name. This parameter is required when connecting to a serverless workgroup and authenticating using either Secrets Manager or temporary credentials.
  final pulumi.Input<String?>? workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIdentifier': ?clusterIdentifier,
      'database': database,
      'dbUser': ?dbUser,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatementParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  StatementParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'secretArn': ?secretArn,
      'sql': sql,
      'statementName': ?statementName,
      'withEvent': ?withEvent,
      'workgroupName': ?workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      dbUser: pulumi.decodeOptionalInput(map['dbUser'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(value, StatementParameter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
      sql: pulumi.decodeInput(map['sql'], pulumi.decodeString),
      statementName: pulumi.decodeOptionalInput(
        map['statementName'],
        pulumi.decodeString,
      ),
      withEvent: pulumi.decodeOptionalInput(
        map['withEvent'],
        pulumi.decodeBool,
      ),
      workgroupName: pulumi.decodeOptionalInput(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
