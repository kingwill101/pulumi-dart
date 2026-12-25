import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_tablesdb_row_tablesdb_row_args_doc}
/// The set of arguments for TablesdbRow.
/// {@endtemplate}
/// {@macro pulumi_index_tablesdb_row_tablesdb_row_args_doc}
class const TablesdbRowArgs({
  /// The row data as a JSON object. Keys are column keys, values are column values.
  required final pulumi.Input<String> data,

  /// The database ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// Row permissions.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The table ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> tableId,

  /// The row ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tablesdbRowId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': data,
      'databaseId': databaseId,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'tableId': tableId,
      'tablesdbRowId': ?tablesdbRowId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
      tablesdbRowId: pulumi.decodeOptionalInput(
        map['tablesdbRowId'],
        pulumi.decodeString,
      ),
    );
  }
}
