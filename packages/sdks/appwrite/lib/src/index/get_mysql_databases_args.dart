import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_mysql_databases_get_mysql_databases_args_doc}
/// Arguments for getMysqlDatabases.
/// {@endtemplate}
/// {@macro pulumi_index_get_mysql_databases_get_mysql_databases_args_doc}
class const GetMysqlDatabasesArgs({
  final pulumi.Input<String?>? projectId,
  final pulumi.Input<List<String>?>? queries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectId': ?projectId, 'queries': ?queries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      queries: pulumi.decodeOptionalInput(
        map['queries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
