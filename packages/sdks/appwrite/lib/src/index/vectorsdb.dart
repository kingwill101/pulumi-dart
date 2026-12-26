import 'package:pulumi/pulumi.dart' as pulumi;

import 'vectorsdb_args.dart';
import 'vectorsdb_state.dart';

class Vectorsdb extends pulumi.CustomResource {
  /// The database creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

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

  /// The database ID. Must be unique within the project. Generated when omitted. Changing this forces a new resource to be created.
  late final pulumi.Output<String> vectorsdbId;

  /// Creates a new [Vectorsdb].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Vectorsdb]. {@macro pulumi_index_vectorsdb_vectorsdb_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Vectorsdb(
    String name, {
    VectorsdbArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/vectorsdb:Vectorsdb',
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
    engine = registerOutput<String>('engine');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    replicas = registerOutput<int>('replicas');
    specification = registerOutput<String>('specification');
    status = registerOutput<String>('status');
    syncMode = registerOutput<String>('syncMode');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    vectorsdbId = registerOutput<String>('vectorsdbId');
  }

  /// Gets an existing [Vectorsdb] resource's state with the given [name] and [id].
  static Vectorsdb get(
    String name,
    pulumi.Input<String> id, {
    VectorsdbState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Vectorsdb._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Vectorsdb._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/vectorsdb:Vectorsdb',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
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
    vectorsdbId = registerOutput<String>('vectorsdbId');
  }

  /// Creates a typed reference to an existing [Vectorsdb] resource.
  Vectorsdb.reference(String urn)
    : super(
        'appwrite:index/vectorsdb:Vectorsdb',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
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
    vectorsdbId = registerOutput<String>('vectorsdbId');
  }
}
