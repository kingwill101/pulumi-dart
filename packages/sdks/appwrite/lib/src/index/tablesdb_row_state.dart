import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TablesdbRow resources.
class const TablesdbRowState({
  /// The row creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The row data as a JSON object. Keys are column keys, values are column values.
  final pulumi.Input<String?>? data,

  /// The database ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseId,

  /// Row permissions.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The table ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tableId,

  /// The row ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tablesdbRowId,

  /// The row last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'data': ?data,
      'databaseId': ?databaseId,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'tableId': ?tableId,
      'tablesdbRowId': ?tablesdbRowId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      tableId: pulumi.decodeOptionalInput(map['tableId'], pulumi.decodeString),
      tablesdbRowId: pulumi.decodeOptionalInput(
        map['tablesdbRowId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
