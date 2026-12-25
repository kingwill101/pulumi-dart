import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_database_args.dart';
import 'postgresql_database_state.dart';

class PostgresqlDatabase extends pulumi.CustomResource {
  /// The product API that owns this database.
  late final pulumi.Output<String> api;

  /// The database backend provider.
  late final pulumi.Output<String> backend;

  /// Whether automatic backups are enabled.
  late final pulumi.Output<bool> backupEnabled;

  /// The password to connect with. Rotate it out of band; this provider only reads it.
  late final pulumi.Output<String> connectionPassword;

  /// The port to connect to.
  late final pulumi.Output<int> connectionPort;

  /// The full connection URI, including credentials.
  late final pulumi.Output<String> connectionString;

  /// The username to connect with.
  late final pulumi.Output<String> connectionUser;

  /// The container status for lifecycle-managed runtimes.
  late final pulumi.Output<String> containerStatus;

  /// The allocated CPU in millicores.
  late final pulumi.Output<int> cpu;

  /// The database creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The database engine reported by the server.
  late final pulumi.Output<String> engine;

  /// The error message reported by the server when the status is `failed`.
  late final pulumi.Output<String> error;

  /// The hostname to connect to.
  late final pulumi.Output<String> hostname;

  /// Minutes of inactivity, from 5 to 60, before the database container scales to zero. Applies to shared-pool specifications only.
  late final pulumi.Output<int> idleTimeoutMinutes;

  /// When the database is expected to be considered idle, in ISO 8601 format.
  late final pulumi.Output<String> idleUntil;

  /// The last activity timestamp in ISO 8601 format.
  late final pulumi.Output<String> lastAccessedAt;

  /// The idle-lifecycle state: `active`, `warm`, `cold` or `hibernated`.
  late final pulumi.Output<String> lifecycleState;

  /// The day of the week the maintenance window starts. One of `sun`, `mon`, `tue`, `wed`, `thu`, `fri` or `sat`. Must be set together with `maintenanceWindowHourUtc`.
  late final pulumi.Output<String> maintenanceWindowDay;

  /// The hour in UTC (0-23) the maintenance window starts. Must be set together with `maintenanceWindowDay`.
  late final pulumi.Output<int> maintenanceWindowHourUtc;

  /// The allocated memory in MB.
  late final pulumi.Output<int> memory;

  /// Whether metrics collection is enabled.
  late final pulumi.Output<bool> metricsEnabled;

  /// The database display name.
  late final pulumi.Output<String> name;

  /// How long an idle client connection is held open before the server closes it.
  late final pulumi.Output<int> networkIdleTimeoutSeconds;

  /// IP addresses and CIDR ranges allowed to connect. An empty set allows any address.
  late final pulumi.Output<List<String>> networkIpAllowlists;

  /// The maximum number of concurrent client connections.
  late final pulumi.Output<int> networkMaxConnections;

  /// The node pool the database is scheduled on.
  late final pulumi.Output<String> nodePool;

  /// Whether point-in-time recovery is enabled.
  late final pulumi.Output<bool> pitr;

  /// How many days of point-in-time recovery data to retain.
  late final pulumi.Output<int> pitrRetentionDays;

  /// The database ID. Must be unique within the project. Generated when omitted. Changing this forces a new resource to be created.
  late final pulumi.Output<String> postgresqlDatabaseId;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The number of high availability replicas. High availability is enabled when greater than 0.
  late final pulumi.Output<int> replicas;

  /// The compute specification slug, for example `s-1vcpu-1gb`. Read the available slugs from the corresponding specifications data source. Changing this resizes the database in place.
  late final pulumi.Output<String> specification;

  /// The statement types the SQL API accepts. Defaults to read/write DML only; DDL and DCL types (`CREATE`, `ALTER`, `DROP`, `TRUNCATE`, `GRANT`, `REVOKE`) are opt-in.
  late final pulumi.Output<List<String>> sqlApiAllowedStatements;

  /// Whether the SQL API sidecar is enabled, allowing statements to be run over the Appwrite API.
  late final pulumi.Output<bool> sqlApiEnabled;

  /// The maximum serialized SQL API result payload in bytes. Larger results are truncated.
  late final pulumi.Output<int> sqlApiMaxBytes;

  /// The maximum number of rows returned per SQL API execution. Larger results are truncated.
  late final pulumi.Output<int> sqlApiMaxRows;

  /// The maximum server-side SQL API execution time in seconds before a query is canceled.
  late final pulumi.Output<int> sqlApiTimeoutSeconds;

  /// Whether SSL/TLS is required for client connections.
  late final pulumi.Output<bool> ssl;

  /// The desired database status. Set to `paused` to stop the database without deleting it, and back to `ready` to resume it. Left unset, the status is only read back from the server.
  late final pulumi.Output<String> status;

  /// The allocated storage in GB.
  late final pulumi.Output<int> storage;

  /// Whether storage expands automatically as it fills up.
  late final pulumi.Output<bool> storageAutoscaling;

  /// The storage ceiling in GB for autoscaling. 0 means no limit.
  late final pulumi.Output<int> storageAutoscalingMaxGb;

  /// The storage usage percentage that triggers automatic expansion.
  late final pulumi.Output<int> storageAutoscalingThresholdPercent;

  /// The storage class backing the volume.
  late final pulumi.Output<String> storageClass;

  /// The maximum storage allowed in GB. 0 means the system default.
  late final pulumi.Output<int> storageMaxGb;

  /// The replication sync mode. One of `async`, `sync` or `quorum`. Only meaningful when `replicas` is greater than 0.
  late final pulumi.Output<String> syncMode;

  /// The database last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The PostgreSQL engine version. Changing this performs an in-place major version upgrade, which cannot be rolled back.
  late final pulumi.Output<String> version;

  /// Creates a new [PostgresqlDatabase].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PostgresqlDatabase]. {@macro pulumi_index_postgresql_database_postgresql_database_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PostgresqlDatabase(
    String name, {
    PostgresqlDatabaseArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlDatabase:PostgresqlDatabase',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const [
           'connectionPassword',
           'connectionString',
         ],
       ) {
    api = registerOutput<String>('api');
    backend = registerOutput<String>('backend');
    backupEnabled = registerOutput<bool>('backupEnabled');
    connectionPassword = registerOutput<String>(
      'connectionPassword',
      isSecret: true,
    );
    connectionPort = registerOutput<int>('connectionPort');
    connectionString = registerOutput<String>(
      'connectionString',
      isSecret: true,
    );
    connectionUser = registerOutput<String>('connectionUser');
    containerStatus = registerOutput<String>('containerStatus');
    cpu = registerOutput<int>('cpu');
    createdAt = registerOutput<String>('createdAt');
    engine = registerOutput<String>('engine');
    error = registerOutput<String>('error');
    hostname = registerOutput<String>('hostname');
    idleTimeoutMinutes = registerOutput<int>('idleTimeoutMinutes');
    idleUntil = registerOutput<String>('idleUntil');
    lastAccessedAt = registerOutput<String>('lastAccessedAt');
    lifecycleState = registerOutput<String>('lifecycleState');
    maintenanceWindowDay = registerOutput<String>('maintenanceWindowDay');
    maintenanceWindowHourUtc = registerOutput<int>('maintenanceWindowHourUtc');
    memory = registerOutput<int>('memory');
    metricsEnabled = registerOutput<bool>('metricsEnabled');
    this.name = registerOutput<String>('name');
    networkIdleTimeoutSeconds = registerOutput<int>(
      'networkIdleTimeoutSeconds',
    );
    networkIpAllowlists = registerOutput<List<String>>(
      'networkIpAllowlists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    networkMaxConnections = registerOutput<int>('networkMaxConnections');
    nodePool = registerOutput<String>('nodePool');
    pitr = registerOutput<bool>('pitr');
    pitrRetentionDays = registerOutput<int>('pitrRetentionDays');
    postgresqlDatabaseId = registerOutput<String>('postgresqlDatabaseId');
    projectId = registerOutput<String>('projectId');
    replicas = registerOutput<int>('replicas');
    specification = registerOutput<String>('specification');
    sqlApiAllowedStatements = registerOutput<List<String>>(
      'sqlApiAllowedStatements',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sqlApiEnabled = registerOutput<bool>('sqlApiEnabled');
    sqlApiMaxBytes = registerOutput<int>('sqlApiMaxBytes');
    sqlApiMaxRows = registerOutput<int>('sqlApiMaxRows');
    sqlApiTimeoutSeconds = registerOutput<int>('sqlApiTimeoutSeconds');
    ssl = registerOutput<bool>('ssl');
    status = registerOutput<String>('status');
    storage = registerOutput<int>('storage');
    storageAutoscaling = registerOutput<bool>('storageAutoscaling');
    storageAutoscalingMaxGb = registerOutput<int>('storageAutoscalingMaxGb');
    storageAutoscalingThresholdPercent = registerOutput<int>(
      'storageAutoscalingThresholdPercent',
    );
    storageClass = registerOutput<String>('storageClass');
    storageMaxGb = registerOutput<int>('storageMaxGb');
    syncMode = registerOutput<String>('syncMode');
    updatedAt = registerOutput<String>('updatedAt');
    version = registerOutput<String>('version');
  }

  /// Gets an existing [PostgresqlDatabase] resource's state with the given [name] and [id].
  static PostgresqlDatabase get(
    String name,
    pulumi.Input<String> id, {
    PostgresqlDatabaseState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PostgresqlDatabase._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PostgresqlDatabase._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlDatabase:PostgresqlDatabase',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    api = registerOutput<String>('api');
    backend = registerOutput<String>('backend');
    backupEnabled = registerOutput<bool>('backupEnabled');
    connectionPassword = registerOutput<String>(
      'connectionPassword',
      isSecret: true,
    );
    connectionPort = registerOutput<int>('connectionPort');
    connectionString = registerOutput<String>(
      'connectionString',
      isSecret: true,
    );
    connectionUser = registerOutput<String>('connectionUser');
    containerStatus = registerOutput<String>('containerStatus');
    cpu = registerOutput<int>('cpu');
    createdAt = registerOutput<String>('createdAt');
    engine = registerOutput<String>('engine');
    error = registerOutput<String>('error');
    hostname = registerOutput<String>('hostname');
    idleTimeoutMinutes = registerOutput<int>('idleTimeoutMinutes');
    idleUntil = registerOutput<String>('idleUntil');
    lastAccessedAt = registerOutput<String>('lastAccessedAt');
    lifecycleState = registerOutput<String>('lifecycleState');
    maintenanceWindowDay = registerOutput<String>('maintenanceWindowDay');
    maintenanceWindowHourUtc = registerOutput<int>('maintenanceWindowHourUtc');
    memory = registerOutput<int>('memory');
    metricsEnabled = registerOutput<bool>('metricsEnabled');
    this.name = registerOutput<String>('name');
    networkIdleTimeoutSeconds = registerOutput<int>(
      'networkIdleTimeoutSeconds',
    );
    networkIpAllowlists = registerOutput<List<String>>(
      'networkIpAllowlists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    networkMaxConnections = registerOutput<int>('networkMaxConnections');
    nodePool = registerOutput<String>('nodePool');
    pitr = registerOutput<bool>('pitr');
    pitrRetentionDays = registerOutput<int>('pitrRetentionDays');
    postgresqlDatabaseId = registerOutput<String>('postgresqlDatabaseId');
    projectId = registerOutput<String>('projectId');
    replicas = registerOutput<int>('replicas');
    specification = registerOutput<String>('specification');
    sqlApiAllowedStatements = registerOutput<List<String>>(
      'sqlApiAllowedStatements',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sqlApiEnabled = registerOutput<bool>('sqlApiEnabled');
    sqlApiMaxBytes = registerOutput<int>('sqlApiMaxBytes');
    sqlApiMaxRows = registerOutput<int>('sqlApiMaxRows');
    sqlApiTimeoutSeconds = registerOutput<int>('sqlApiTimeoutSeconds');
    ssl = registerOutput<bool>('ssl');
    status = registerOutput<String>('status');
    storage = registerOutput<int>('storage');
    storageAutoscaling = registerOutput<bool>('storageAutoscaling');
    storageAutoscalingMaxGb = registerOutput<int>('storageAutoscalingMaxGb');
    storageAutoscalingThresholdPercent = registerOutput<int>(
      'storageAutoscalingThresholdPercent',
    );
    storageClass = registerOutput<String>('storageClass');
    storageMaxGb = registerOutput<int>('storageMaxGb');
    syncMode = registerOutput<String>('syncMode');
    updatedAt = registerOutput<String>('updatedAt');
    version = registerOutput<String>('version');
  }

  /// Creates a typed reference to an existing [PostgresqlDatabase] resource.
  PostgresqlDatabase.reference(String urn)
    : super(
        'appwrite:index/postgresqlDatabase:PostgresqlDatabase',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const [
          'connectionPassword',
          'connectionString',
        ],
        isResourceReference: true,
      ) {
    api = registerOutput<String>('api');
    backend = registerOutput<String>('backend');
    backupEnabled = registerOutput<bool>('backupEnabled');
    connectionPassword = registerOutput<String>(
      'connectionPassword',
      isSecret: true,
    );
    connectionPort = registerOutput<int>('connectionPort');
    connectionString = registerOutput<String>(
      'connectionString',
      isSecret: true,
    );
    connectionUser = registerOutput<String>('connectionUser');
    containerStatus = registerOutput<String>('containerStatus');
    cpu = registerOutput<int>('cpu');
    createdAt = registerOutput<String>('createdAt');
    engine = registerOutput<String>('engine');
    error = registerOutput<String>('error');
    hostname = registerOutput<String>('hostname');
    idleTimeoutMinutes = registerOutput<int>('idleTimeoutMinutes');
    idleUntil = registerOutput<String>('idleUntil');
    lastAccessedAt = registerOutput<String>('lastAccessedAt');
    lifecycleState = registerOutput<String>('lifecycleState');
    maintenanceWindowDay = registerOutput<String>('maintenanceWindowDay');
    maintenanceWindowHourUtc = registerOutput<int>('maintenanceWindowHourUtc');
    memory = registerOutput<int>('memory');
    metricsEnabled = registerOutput<bool>('metricsEnabled');
    name = registerOutput<String>('name');
    networkIdleTimeoutSeconds = registerOutput<int>(
      'networkIdleTimeoutSeconds',
    );
    networkIpAllowlists = registerOutput<List<String>>(
      'networkIpAllowlists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    networkMaxConnections = registerOutput<int>('networkMaxConnections');
    nodePool = registerOutput<String>('nodePool');
    pitr = registerOutput<bool>('pitr');
    pitrRetentionDays = registerOutput<int>('pitrRetentionDays');
    postgresqlDatabaseId = registerOutput<String>('postgresqlDatabaseId');
    projectId = registerOutput<String>('projectId');
    replicas = registerOutput<int>('replicas');
    specification = registerOutput<String>('specification');
    sqlApiAllowedStatements = registerOutput<List<String>>(
      'sqlApiAllowedStatements',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sqlApiEnabled = registerOutput<bool>('sqlApiEnabled');
    sqlApiMaxBytes = registerOutput<int>('sqlApiMaxBytes');
    sqlApiMaxRows = registerOutput<int>('sqlApiMaxRows');
    sqlApiTimeoutSeconds = registerOutput<int>('sqlApiTimeoutSeconds');
    ssl = registerOutput<bool>('ssl');
    status = registerOutput<String>('status');
    storage = registerOutput<int>('storage');
    storageAutoscaling = registerOutput<bool>('storageAutoscaling');
    storageAutoscalingMaxGb = registerOutput<int>('storageAutoscalingMaxGb');
    storageAutoscalingThresholdPercent = registerOutput<int>(
      'storageAutoscalingThresholdPercent',
    );
    storageClass = registerOutput<String>('storageClass');
    storageMaxGb = registerOutput<int>('storageMaxGb');
    syncMode = registerOutput<String>('syncMode');
    updatedAt = registerOutput<String>('updatedAt');
    version = registerOutput<String>('version');
  }
}
