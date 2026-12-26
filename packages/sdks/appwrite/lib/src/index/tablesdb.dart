import 'package:pulumi/pulumi.dart' as pulumi;

import 'tablesdb_args.dart';
import 'tablesdb_state.dart';

class Tablesdb extends pulumi.CustomResource {
  /// The database creation timestamp.
  late final pulumi.Output<String> createdAt;

  /// Whether the database is enabled. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The database name.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The database ID. Must be unique within the project. Changing this forces a new resource to be created.
  late final pulumi.Output<String> tablesdbId;

  /// The database last update timestamp.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [Tablesdb].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Tablesdb]. {@macro pulumi_index_tablesdb_tablesdb_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Tablesdb(
    String name, {
    TablesdbArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdb:Tablesdb',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    tablesdbId = registerOutput<String>('tablesdbId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [Tablesdb] resource's state with the given [name] and [id].
  static Tablesdb get(
    String name,
    pulumi.Input<String> id, {
    TablesdbState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Tablesdb._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Tablesdb._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/tablesdb:Tablesdb',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    tablesdbId = registerOutput<String>('tablesdbId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [Tablesdb] resource.
  Tablesdb.reference(String urn)
    : super(
        'appwrite:index/tablesdb:Tablesdb',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    tablesdbId = registerOutput<String>('tablesdbId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
