import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_pooler_args.dart';
import 'postgresql_pooler_state.dart';

class PostgresqlPooler extends pulumi.CustomResource {
  /// The dedicated database ID whose pooler is configured. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// The default pool size per user.
  late final pulumi.Output<int> defaultPoolSize;

  /// Whether connection pooling is enabled.
  late final pulumi.Output<bool> enabled;

  /// The client-connection ceiling the pooler accepts. Read-only on PostgreSQL, where the pooler has no client cap of its own and this reports the database's `networkMaxConnections` instead. Size it through the database's specification.
  late final pulumi.Output<int> maxConnections;

  /// The pool mode. `transaction` returns a connection to the pool after each transaction; `session` holds it for the whole client session.
  late final pulumi.Output<String> mode;

  /// The CPU limit for the pooler sidecar as a Kubernetes quantity, for example `200m`.
  late final pulumi.Output<String> poolerCpuLimit;

  /// The CPU request for the pooler sidecar as a Kubernetes quantity, for example `100m`. Defaults to a proportion of the database CPU.
  late final pulumi.Output<String> poolerCpuRequest;

  /// The memory limit for the pooler sidecar as a Kubernetes quantity, for example `128Mi`.
  late final pulumi.Output<String> poolerMemoryLimit;

  /// The memory request for the pooler sidecar as a Kubernetes quantity, for example `64Mi`.
  late final pulumi.Output<String> poolerMemoryRequest;

  /// The port the pooler listens on.
  late final pulumi.Output<int> port;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Whether SELECTs are routed to high availability replicas while writes and locked reads stay on the primary. Only active when the database has replicas.
  late final pulumi.Output<bool> readWriteSplitting;

  /// Creates a new [PostgresqlPooler].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PostgresqlPooler]. {@macro pulumi_index_postgresql_pooler_postgresql_pooler_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PostgresqlPooler(
    String name, {
    PostgresqlPoolerArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlPooler:PostgresqlPooler',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    databaseId = registerOutput<String>('databaseId');
    defaultPoolSize = registerOutput<int>('defaultPoolSize');
    enabled = registerOutput<bool>('enabled');
    maxConnections = registerOutput<int>('maxConnections');
    mode = registerOutput<String>('mode');
    poolerCpuLimit = registerOutput<String>('poolerCpuLimit');
    poolerCpuRequest = registerOutput<String>('poolerCpuRequest');
    poolerMemoryLimit = registerOutput<String>('poolerMemoryLimit');
    poolerMemoryRequest = registerOutput<String>('poolerMemoryRequest');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    readWriteSplitting = registerOutput<bool>('readWriteSplitting');
  }

  /// Gets an existing [PostgresqlPooler] resource's state with the given [name] and [id].
  static PostgresqlPooler get(
    String name,
    pulumi.Input<String> id, {
    PostgresqlPoolerState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PostgresqlPooler._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PostgresqlPooler._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlPooler:PostgresqlPooler',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    databaseId = registerOutput<String>('databaseId');
    defaultPoolSize = registerOutput<int>('defaultPoolSize');
    enabled = registerOutput<bool>('enabled');
    maxConnections = registerOutput<int>('maxConnections');
    mode = registerOutput<String>('mode');
    poolerCpuLimit = registerOutput<String>('poolerCpuLimit');
    poolerCpuRequest = registerOutput<String>('poolerCpuRequest');
    poolerMemoryLimit = registerOutput<String>('poolerMemoryLimit');
    poolerMemoryRequest = registerOutput<String>('poolerMemoryRequest');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    readWriteSplitting = registerOutput<bool>('readWriteSplitting');
  }

  /// Creates a typed reference to an existing [PostgresqlPooler] resource.
  PostgresqlPooler.reference(String urn)
    : super(
        'appwrite:index/postgresqlPooler:PostgresqlPooler',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    databaseId = registerOutput<String>('databaseId');
    defaultPoolSize = registerOutput<int>('defaultPoolSize');
    enabled = registerOutput<bool>('enabled');
    maxConnections = registerOutput<int>('maxConnections');
    mode = registerOutput<String>('mode');
    poolerCpuLimit = registerOutput<String>('poolerCpuLimit');
    poolerCpuRequest = registerOutput<String>('poolerCpuRequest');
    poolerMemoryLimit = registerOutput<String>('poolerMemoryLimit');
    poolerMemoryRequest = registerOutput<String>('poolerMemoryRequest');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    readWriteSplitting = registerOutput<bool>('readWriteSplitting');
  }
}
