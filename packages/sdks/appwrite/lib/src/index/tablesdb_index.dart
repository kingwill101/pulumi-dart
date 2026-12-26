import 'package:pulumi/pulumi.dart' as pulumi;

import 'tablesdb_index_args.dart';
import 'tablesdb_index_state.dart';

class TablesdbIndex extends pulumi.CustomResource {
  /// Array of column keys to index.
  late final pulumi.Output<List<String>> columns;

  /// The creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The database ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// The index key (name). Changing this forces a new resource to be created.
  late final pulumi.Output<String> key;

  /// Array of index orders (asc or desc) for each column.
  late final pulumi.Output<List<String>?> orders;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The table ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> tableId;

  /// Index type: key, unique, or fulltext. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [TablesdbIndex].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TablesdbIndex]. {@macro pulumi_index_tablesdb_index_tablesdb_index_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TablesdbIndex(
    String name, {
    TablesdbIndexArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdbIndex:TablesdbIndex',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    columns = registerOutput<List<String>>(
      'columns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    key = registerOutput<String>('key');
    orders = registerOutput<List<String>?>(
      'orders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    tableId = registerOutput<String>('tableId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [TablesdbIndex] resource's state with the given [name] and [id].
  static TablesdbIndex get(
    String name,
    pulumi.Input<String> id, {
    TablesdbIndexState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return TablesdbIndex._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  TablesdbIndex._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdbIndex:TablesdbIndex',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    columns = registerOutput<List<String>>(
      'columns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    key = registerOutput<String>('key');
    orders = registerOutput<List<String>?>(
      'orders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    tableId = registerOutput<String>('tableId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [TablesdbIndex] resource.
  TablesdbIndex.reference(String urn)
    : super(
        'appwrite:index/tablesdbIndex:TablesdbIndex',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    columns = registerOutput<List<String>>(
      'columns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    key = registerOutput<String>('key');
    orders = registerOutput<List<String>?>(
      'orders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    tableId = registerOutput<String>('tableId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
