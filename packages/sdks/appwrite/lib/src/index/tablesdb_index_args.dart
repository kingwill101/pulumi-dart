import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_tablesdb_index_tablesdb_index_args_doc}
/// The set of arguments for TablesdbIndex.
/// {@endtemplate}
/// {@macro pulumi_index_tablesdb_index_tablesdb_index_args_doc}
class const TablesdbIndexArgs({
  /// Array of column keys to index.
  required final pulumi.Input<List<String>> columns,

  /// The database ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// The index key (name). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? key,

  /// Array of index orders (asc or desc) for each column.
  final pulumi.Input<List<String>?>? orders,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The table ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> tableId,

  /// Index type: key, unique, or fulltext. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': columns,
      'databaseId': databaseId,
      'key': ?key,
      'orders': ?orders,
      'projectId': ?projectId,
      'tableId': tableId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      orders: pulumi.decodeOptionalInput(
        map['orders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
