import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TablesdbIndex resources.
class const TablesdbIndexState({
  /// Array of column keys to index.
  final pulumi.Input<List<String>?>? columns,

  /// The creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The database ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseId,

  /// The index key (name). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? key,

  /// Array of index orders (asc or desc) for each column.
  final pulumi.Input<List<String>?>? orders,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The table ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tableId,

  /// Index type: key, unique, or fulltext. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': ?columns,
      'createdAt': ?createdAt,
      'databaseId': ?databaseId,
      'key': ?key,
      'orders': ?orders,
      'projectId': ?projectId,
      'tableId': ?tableId,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      orders: pulumi.decodeOptionalInput(
        map['orders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      tableId: pulumi.decodeOptionalInput(map['tableId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
