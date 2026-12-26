import 'package:pulumi/pulumi.dart' as pulumi;

import 'tablesdb_table_args.dart';
import 'tablesdb_table_state.dart';

class TablesdbTable extends pulumi.CustomResource {
  /// The table creation timestamp.
  late final pulumi.Output<String> createdAt;

  /// The ID of the database this table belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// Whether the table is enabled. When disabled, the table is inaccessible to users but remains accessible via API keys. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The table name.
  late final pulumi.Output<String> name;

  /// Table-level permissions.
  late final pulumi.Output<List<String>> permissions;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Whether row-level permissions are enabled. Defaults to false.
  late final pulumi.Output<bool> rowSecurity;

  /// The table ID. Must be unique within the database. Changing this forces a new resource to be created.
  late final pulumi.Output<String> tablesdbTableId;

  /// The table last update timestamp.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [TablesdbTable].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TablesdbTable]. {@macro pulumi_index_tablesdb_table_tablesdb_table_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TablesdbTable(
    String name, {
    TablesdbTableArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdbTable:TablesdbTable',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    rowSecurity = registerOutput<bool>('rowSecurity');
    tablesdbTableId = registerOutput<String>('tablesdbTableId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [TablesdbTable] resource's state with the given [name] and [id].
  static TablesdbTable get(
    String name,
    pulumi.Input<String> id, {
    TablesdbTableState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return TablesdbTable._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  TablesdbTable._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdbTable:TablesdbTable',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    rowSecurity = registerOutput<bool>('rowSecurity');
    tablesdbTableId = registerOutput<String>('tablesdbTableId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [TablesdbTable] resource.
  TablesdbTable.reference(String urn)
    : super(
        'appwrite:index/tablesdbTable:TablesdbTable',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    enabled = registerOutput<bool>('enabled');
    name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    rowSecurity = registerOutput<bool>('rowSecurity');
    tablesdbTableId = registerOutput<String>('tablesdbTableId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
