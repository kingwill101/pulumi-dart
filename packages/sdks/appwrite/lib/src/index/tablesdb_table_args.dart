import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_tablesdb_table_tablesdb_table_args_doc}
/// The set of arguments for TablesdbTable.
/// {@endtemplate}
/// {@macro pulumi_index_tablesdb_table_tablesdb_table_args_doc}
class const TablesdbTableArgs({
  /// The ID of the database this table belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// Whether the table is enabled. When disabled, the table is inaccessible to users but remains accessible via API keys. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The table name.
  final pulumi.Input<String?>? name,

  /// Table-level permissions.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Whether row-level permissions are enabled. Defaults to false.
  final pulumi.Input<bool?>? rowSecurity,

  /// The table ID. Must be unique within the database. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tablesdbTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'enabled': ?enabled,
      'name': ?name,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'rowSecurity': ?rowSecurity,
      'tablesdbTableId': ?tablesdbTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      rowSecurity: pulumi.decodeOptionalInput(
        map['rowSecurity'],
        pulumi.decodeBool,
      ),
      tablesdbTableId: pulumi.decodeOptionalInput(
        map['tablesdbTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
