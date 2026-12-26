import 'package:pulumi/pulumi.dart' as pulumi;

import 'tablesdb_row_args.dart';
import 'tablesdb_row_state.dart';

class TablesdbRow extends pulumi.CustomResource {
  /// The row creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The row data as a JSON object. Keys are column keys, values are column values.
  late final pulumi.Output<String> data;

  /// The database ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// Row permissions.
  late final pulumi.Output<List<String>> permissions;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The table ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> tableId;

  /// The row ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> tablesdbRowId;

  /// The row last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [TablesdbRow].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TablesdbRow]. {@macro pulumi_index_tablesdb_row_tablesdb_row_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TablesdbRow(
    String name, {
    TablesdbRowArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdbRow:TablesdbRow',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    data = registerOutput<String>('data');
    databaseId = registerOutput<String>('databaseId');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    tableId = registerOutput<String>('tableId');
    tablesdbRowId = registerOutput<String>('tablesdbRowId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [TablesdbRow] resource's state with the given [name] and [id].
  static TablesdbRow get(
    String name,
    pulumi.Input<String> id, {
    TablesdbRowState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return TablesdbRow._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  TablesdbRow._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdbRow:TablesdbRow',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    data = registerOutput<String>('data');
    databaseId = registerOutput<String>('databaseId');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    tableId = registerOutput<String>('tableId');
    tablesdbRowId = registerOutput<String>('tablesdbRowId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [TablesdbRow] resource.
  TablesdbRow.reference(String urn)
    : super(
        'appwrite:index/tablesdbRow:TablesdbRow',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    data = registerOutput<String>('data');
    databaseId = registerOutput<String>('databaseId');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    tableId = registerOutput<String>('tableId');
    tablesdbRowId = registerOutput<String>('tablesdbRowId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
