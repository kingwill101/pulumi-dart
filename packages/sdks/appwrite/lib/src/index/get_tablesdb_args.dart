import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_tablesdb_get_tablesdb_args_doc}
/// Arguments for getTablesdb.
/// {@endtemplate}
/// {@macro pulumi_index_get_tablesdb_get_tablesdb_args_doc}
class const GetTablesdbArgs({
  required final pulumi.Input<String> id,
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
