import 'package:pulumi/pulumi.dart' as pulumi;

import 'tablesdb_column_args.dart';
import 'tablesdb_column_state.dart';

class TablesdbColumn extends pulumi.CustomResource {
  /// Whether the column is an array. Applies to string, varchar, text, longtext, mediumtext, integer, bigint, float, boolean, enum, email, datetime, url, ip types. Changing this forces a new resource to be created.
  late final pulumi.Output<bool> array;

  /// The column creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The database ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// Default value. Use "true"/"false" for boolean, numeric strings for integer/float.
  late final pulumi.Output<String?> default_;

  /// Array of allowed values. Required for enum type.
  late final pulumi.Output<List<String>?> elements;

  /// Whether the column is encrypted. Applies to string, varchar, text, longtext, mediumtext types. Changing this forces a new resource to be created.
  late final pulumi.Output<bool> encrypt;

  /// Maximum value. Applies to float type.
  late final pulumi.Output<double?> floatMax;

  /// Minimum value. Applies to float type.
  late final pulumi.Output<double?> floatMin;

  /// The column key (name). Changing this forces a new resource to be created.
  late final pulumi.Output<String> key;

  /// Maximum value. Applies to integer and bigint types.
  late final pulumi.Output<int?> max;

  /// Minimum value. Applies to integer and bigint types.
  late final pulumi.Output<int?> min;

  /// Behavior when the parent document is deleted: restrict, cascade, setNull. Applies to relationship type.
  late final pulumi.Output<String?> onDelete;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The ID of the related table. Required for relationship type. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> relatedTableId;

  /// The relationship type: oneToOne, oneToMany, manyToOne, manyToMany. Required for relationship type. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> relationshipType;

  /// Whether the column is required.
  late final pulumi.Output<bool> required;

  /// Maximum length. Required for string and varchar types.
  late final pulumi.Output<int?> size;

  /// The table ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> tableId;

  /// Whether the relationship is two-way. Applies to relationship type.
  late final pulumi.Output<bool?> twoWay;

  /// The key for the two-way relationship column. Applies to relationship type.
  late final pulumi.Output<String?> twoWayKey;

  /// The column type. One of: varchar, text, longtext, mediumtext, integer, bigint, float, boolean, enum, email, datetime, url, ip, point, line, polygon, relationship, string. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The column last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [TablesdbColumn].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TablesdbColumn]. {@macro pulumi_index_tablesdb_column_tablesdb_column_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TablesdbColumn(
    String name, {
    TablesdbColumnArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdbColumn:TablesdbColumn',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    array = registerOutput<bool>('array');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    default_ = registerOutput<String?>('default');
    elements = registerOutput<List<String>?>(
      'elements',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    encrypt = registerOutput<bool>('encrypt');
    floatMax = registerOutput<double?>('floatMax');
    floatMin = registerOutput<double?>('floatMin');
    key = registerOutput<String>('key');
    max = registerOutput<int?>('max');
    min = registerOutput<int?>('min');
    onDelete = registerOutput<String?>('onDelete');
    projectId = registerOutput<String>('projectId');
    relatedTableId = registerOutput<String?>('relatedTableId');
    relationshipType = registerOutput<String?>('relationshipType');
    required = registerOutput<bool>('required');
    size = registerOutput<int?>('size');
    tableId = registerOutput<String>('tableId');
    twoWay = registerOutput<bool?>('twoWay');
    twoWayKey = registerOutput<String?>('twoWayKey');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [TablesdbColumn] resource's state with the given [name] and [id].
  static TablesdbColumn get(
    String name,
    pulumi.Input<String> id, {
    TablesdbColumnState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return TablesdbColumn._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  TablesdbColumn._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdbColumn:TablesdbColumn',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    array = registerOutput<bool>('array');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    default_ = registerOutput<String?>('default');
    elements = registerOutput<List<String>?>(
      'elements',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    encrypt = registerOutput<bool>('encrypt');
    floatMax = registerOutput<double?>('floatMax');
    floatMin = registerOutput<double?>('floatMin');
    key = registerOutput<String>('key');
    max = registerOutput<int?>('max');
    min = registerOutput<int?>('min');
    onDelete = registerOutput<String?>('onDelete');
    projectId = registerOutput<String>('projectId');
    relatedTableId = registerOutput<String?>('relatedTableId');
    relationshipType = registerOutput<String?>('relationshipType');
    required = registerOutput<bool>('required');
    size = registerOutput<int?>('size');
    tableId = registerOutput<String>('tableId');
    twoWay = registerOutput<bool?>('twoWay');
    twoWayKey = registerOutput<String?>('twoWayKey');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [TablesdbColumn] resource.
  TablesdbColumn.reference(String urn)
    : super(
        'appwrite:index/tablesdbColumn:TablesdbColumn',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    array = registerOutput<bool>('array');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    default_ = registerOutput<String?>('default');
    elements = registerOutput<List<String>?>(
      'elements',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    encrypt = registerOutput<bool>('encrypt');
    floatMax = registerOutput<double?>('floatMax');
    floatMin = registerOutput<double?>('floatMin');
    key = registerOutput<String>('key');
    max = registerOutput<int?>('max');
    min = registerOutput<int?>('min');
    onDelete = registerOutput<String?>('onDelete');
    projectId = registerOutput<String>('projectId');
    relatedTableId = registerOutput<String?>('relatedTableId');
    relationshipType = registerOutput<String?>('relationshipType');
    required = registerOutput<bool>('required');
    size = registerOutput<int?>('size');
    tableId = registerOutput<String>('tableId');
    twoWay = registerOutput<bool?>('twoWay');
    twoWayKey = registerOutput<String?>('twoWayKey');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
