import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_tablesdb_column_tablesdb_column_args_doc}
/// The set of arguments for TablesdbColumn.
/// {@endtemplate}
/// {@macro pulumi_index_tablesdb_column_tablesdb_column_args_doc}
class const TablesdbColumnArgs({
  /// Whether the column is an array. Applies to string, varchar, text, longtext, mediumtext, integer, bigint, float, boolean, enum, email, datetime, url, ip types. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? array,

  /// The database ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// Default value. Use "true"/"false" for boolean, numeric strings for integer/float.
  final pulumi.Input<String?>? default_,

  /// Array of allowed values. Required for enum type.
  final pulumi.Input<List<String>?>? elements,

  /// Whether the column is encrypted. Applies to string, varchar, text, longtext, mediumtext types. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? encrypt,

  /// Maximum value. Applies to float type.
  final pulumi.Input<double?>? floatMax,

  /// Minimum value. Applies to float type.
  final pulumi.Input<double?>? floatMin,

  /// The column key (name). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? key,

  /// Maximum value. Applies to integer and bigint types.
  final pulumi.Input<int?>? max,

  /// Minimum value. Applies to integer and bigint types.
  final pulumi.Input<int?>? min,

  /// Behavior when the parent document is deleted: restrict, cascade, setNull. Applies to relationship type.
  final pulumi.Input<String?>? onDelete,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The ID of the related table. Required for relationship type. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? relatedTableId,

  /// The relationship type: oneToOne, oneToMany, manyToOne, manyToMany. Required for relationship type. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? relationshipType,

  /// Whether the column is required.
  final pulumi.Input<bool?>? required,

  /// Maximum length. Required for string and varchar types.
  final pulumi.Input<int?>? size,

  /// The table ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> tableId,

  /// Whether the relationship is two-way. Applies to relationship type.
  final pulumi.Input<bool?>? twoWay,

  /// The key for the two-way relationship column. Applies to relationship type.
  final pulumi.Input<String?>? twoWayKey,

  /// The column type. One of: varchar, text, longtext, mediumtext, integer, bigint, float, boolean, enum, email, datetime, url, ip, point, line, polygon, relationship, string. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'array': ?array,
      'databaseId': databaseId,
      'default': ?default_,
      'elements': ?elements,
      'encrypt': ?encrypt,
      'floatMax': ?floatMax,
      'floatMin': ?floatMin,
      'key': ?key,
      'max': ?max,
      'min': ?min,
      'onDelete': ?onDelete,
      'projectId': ?projectId,
      'relatedTableId': ?relatedTableId,
      'relationshipType': ?relationshipType,
      'required': ?required,
      'size': ?size,
      'tableId': tableId,
      'twoWay': ?twoWay,
      'twoWayKey': ?twoWayKey,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      array: pulumi.decodeOptionalInput(map['array'], pulumi.decodeBool),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeString),
      elements: pulumi.decodeOptionalInput(
        map['elements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      encrypt: pulumi.decodeOptionalInput(map['encrypt'], pulumi.decodeBool),
      floatMax: pulumi.decodeOptionalInput(
        map['floatMax'],
        pulumi.decodeNumber,
      ),
      floatMin: pulumi.decodeOptionalInput(
        map['floatMin'],
        pulumi.decodeNumber,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
      onDelete: pulumi.decodeOptionalInput(
        map['onDelete'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      relatedTableId: pulumi.decodeOptionalInput(
        map['relatedTableId'],
        pulumi.decodeString,
      ),
      relationshipType: pulumi.decodeOptionalInput(
        map['relationshipType'],
        pulumi.decodeString,
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
      twoWay: pulumi.decodeOptionalInput(map['twoWay'], pulumi.decodeBool),
      twoWayKey: pulumi.decodeOptionalInput(
        map['twoWayKey'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
