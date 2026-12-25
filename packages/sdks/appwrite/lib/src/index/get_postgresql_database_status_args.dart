import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_postgresql_database_status_get_postgresql_database_status_args_doc}
/// Arguments for getPostgresqlDatabaseStatus.
/// {@endtemplate}
/// {@macro pulumi_index_get_postgresql_database_status_get_postgresql_database_status_args_doc}
class const GetPostgresqlDatabaseStatusArgs({
  required final pulumi.Input<String> databaseId,
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'databaseId': databaseId, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
