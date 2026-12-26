import 'package:pulumi/pulumi.dart' as pulumi;

import 'documentsdb_args.dart';
import 'documentsdb_state.dart';

class Documentsdb extends pulumi.CustomResource {
  /// The database creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The database ID. Must be unique within the project. Generated when omitted. Changing this forces a new resource to be created.
  late final pulumi.Output<String> documentsdbId;

  /// Whether the database is enabled. When disabled it is inaccessible to users but still reachable with an API key. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The engine the dedicated backing runs on. Empty when the database has no dedicated backing.
  late final pulumi.Output<String> engine;

  /// The database name.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The number of high availability replicas on the dedicated backing, excluding the primary.
  late final pulumi.Output<int> replicas;

  /// The compute specification slug of the dedicated backing, for example `s-1vcpu-1gb`. Omit to use the deployment's shared pool, which requires that one is configured; otherwise this is mandatory.
  late final pulumi.Output<String> specification;

  /// The dedicated backing's lifecycle status. Empty when the database has no dedicated backing.
  late final pulumi.Output<String> status;

  /// The replication sync mode of the dedicated backing. One of `async`, `sync` or `quorum`. Only meaningful when `replicas` is greater than 0.
  late final pulumi.Output<String> syncMode;

  /// The database type reported by the server.
  late final pulumi.Output<String> type;

  /// The database last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [Documentsdb].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Documentsdb]. {@macro pulumi_index_documentsdb_documentsdb_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Documentsdb(
    String name, {
    DocumentsdbArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/documentsdb:Documentsdb',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    documentsdbId = registerOutput<String>('documentsdbId');
    enabled = registerOutput<bool>('enabled');
    engine = registerOutput<String>('engine');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    replicas = registerOutput<int>('replicas');
    specification = registerOutput<String>('specification');
    status = registerOutput<String>('status');
    syncMode = registerOutput<String>('syncMode');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [Documentsdb] resource's state with the given [name] and [id].
  static Documentsdb get(
    String name,
    pulumi.Input<String> id, {
    DocumentsdbState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Documentsdb._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Documentsdb._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/documentsdb:Documentsdb',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    documentsdbId = registerOutput<String>('documentsdbId');
    enabled = registerOutput<bool>('enabled');
    engine = registerOutput<String>('engine');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    replicas = registerOutput<int>('replicas');
    specification = registerOutput<String>('specification');
    status = registerOutput<String>('status');
    syncMode = registerOutput<String>('syncMode');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [Documentsdb] resource.
  Documentsdb.reference(String urn)
    : super(
        'appwrite:index/documentsdb:Documentsdb',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    documentsdbId = registerOutput<String>('documentsdbId');
    enabled = registerOutput<bool>('enabled');
    engine = registerOutput<String>('engine');
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    replicas = registerOutput<int>('replicas');
    specification = registerOutput<String>('specification');
    status = registerOutput<String>('status');
    syncMode = registerOutput<String>('syncMode');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
