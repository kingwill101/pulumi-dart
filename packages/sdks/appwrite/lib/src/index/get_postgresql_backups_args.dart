import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_postgresql_backups_get_postgresql_backups_args_doc}
/// Arguments for getPostgresqlBackups.
/// {@endtemplate}
/// {@macro pulumi_index_get_postgresql_backups_get_postgresql_backups_args_doc}
class const GetPostgresqlBackupsArgs({
  required final pulumi.Input<String> databaseId,
  final pulumi.Input<String?>? projectId,
  final pulumi.Input<List<String>?>? queries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'projectId': ?projectId,
      'queries': ?queries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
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
