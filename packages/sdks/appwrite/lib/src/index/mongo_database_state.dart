import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MongoDatabase resources.
class const MongoDatabaseState({
  /// The product API that owns this database.
  final pulumi.Input<String?>? api,

  /// The database backend provider.
  final pulumi.Input<String?>? backend,

  /// Whether automatic backups are enabled.
  final pulumi.Input<bool?>? backupEnabled,

  /// The password to connect with. Rotate it out of band; this provider only reads it.
  final pulumi.Input<String?>? connectionPassword,

  /// The port to connect to.
  final pulumi.Input<int?>? connectionPort,

  /// The full connection URI, including credentials.
  final pulumi.Input<String?>? connectionString,

  /// The username to connect with.
  final pulumi.Input<String?>? connectionUser,

  /// The container status for lifecycle-managed runtimes.
  final pulumi.Input<String?>? containerStatus,

  /// The allocated CPU in millicores.
  final pulumi.Input<int?>? cpu,

  /// The database creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The database engine reported by the server.
  final pulumi.Input<String?>? engine,

  /// The error message reported by the server when the status is `failed`.
  final pulumi.Input<String?>? error,

  /// The hostname to connect to.
  final pulumi.Input<String?>? hostname,

  /// Minutes of inactivity, from 5 to 60, before the database container scales to zero. Applies to shared-pool specifications only.
  final pulumi.Input<int?>? idleTimeoutMinutes,

  /// When the database is expected to be considered idle, in ISO 8601 format.
  final pulumi.Input<String?>? idleUntil,

  /// The last activity timestamp in ISO 8601 format.
  final pulumi.Input<String?>? lastAccessedAt,

  /// The idle-lifecycle state: `active`, `warm`, `cold` or `hibernated`.
  final pulumi.Input<String?>? lifecycleState,

  /// The day of the week the maintenance window starts. One of `sun`, `mon`, `tue`, `wed`, `thu`, `fri` or `sat`. Must be set together with `maintenanceWindowHourUtc`.
  final pulumi.Input<String?>? maintenanceWindowDay,

  /// The hour in UTC (0-23) the maintenance window starts. Must be set together with `maintenanceWindowDay`.
  final pulumi.Input<int?>? maintenanceWindowHourUtc,

  /// The allocated memory in MB.
  final pulumi.Input<int?>? memory,

  /// Whether metrics collection is enabled.
  final pulumi.Input<bool?>? metricsEnabled,

  /// The database ID. Must be unique within the project. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? mongoDatabaseId,

  /// The database display name.
  final pulumi.Input<String?>? name,

  /// How long an idle client connection is held open before the server closes it.
  final pulumi.Input<int?>? networkIdleTimeoutSeconds,

  /// IP addresses and CIDR ranges allowed to connect. An empty set allows any address.
  final pulumi.Input<List<String>?>? networkIpAllowlists,

  /// The maximum number of concurrent client connections.
  final pulumi.Input<int?>? networkMaxConnections,

  /// The node pool the database is scheduled on.
  final pulumi.Input<String?>? nodePool,

  /// Whether point-in-time recovery is enabled.
  final pulumi.Input<bool?>? pitr,

  /// How many days of point-in-time recovery data to retain.
  final pulumi.Input<int?>? pitrRetentionDays,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The number of high availability replicas. High availability is enabled when greater than 0.
  final pulumi.Input<int?>? replicas,

  /// The compute specification slug, for example `s-1vcpu-1gb`. Read the available slugs from the corresponding specifications data source. Changing this resizes the database in place.
  final pulumi.Input<String?>? specification,

  /// The statement types the SQL API accepts. Defaults to read/write DML only; DDL and DCL types (`CREATE`, `ALTER`, `DROP`, `TRUNCATE`, `GRANT`, `REVOKE`) are opt-in.
  final pulumi.Input<List<String>?>? sqlApiAllowedStatements,

  /// Whether the SQL API sidecar is enabled, allowing statements to be run over the Appwrite API. Note that MongoDB has no SQL execution endpoint, so these settings are accepted but currently have nothing to act on.
  final pulumi.Input<bool?>? sqlApiEnabled,

  /// The maximum serialized SQL API result payload in bytes. Larger results are truncated.
  final pulumi.Input<int?>? sqlApiMaxBytes,

  /// The maximum number of rows returned per SQL API execution. Larger results are truncated.
  final pulumi.Input<int?>? sqlApiMaxRows,

  /// The maximum server-side SQL API execution time in seconds before a query is canceled.
  final pulumi.Input<int?>? sqlApiTimeoutSeconds,

  /// Whether SSL/TLS is required for client connections.
  final pulumi.Input<bool?>? ssl,

  /// The desired database status. Set to `paused` to stop the database without deleting it, and back to `ready` to resume it. Left unset, the status is only read back from the server.
  final pulumi.Input<String?>? status,

  /// The allocated storage in GB.
  final pulumi.Input<int?>? storage,

  /// Whether storage expands automatically as it fills up.
  final pulumi.Input<bool?>? storageAutoscaling,

  /// The storage ceiling in GB for autoscaling. 0 means no limit.
  final pulumi.Input<int?>? storageAutoscalingMaxGb,

  /// The storage usage percentage that triggers automatic expansion.
  final pulumi.Input<int?>? storageAutoscalingThresholdPercent,

  /// The storage class backing the volume.
  final pulumi.Input<String?>? storageClass,

  /// The maximum storage allowed in GB. 0 means the system default.
  final pulumi.Input<int?>? storageMaxGb,

  /// The replication sync mode. One of `async`, `sync` or `quorum`. Only meaningful when `replicas` is greater than 0.
  final pulumi.Input<String?>? syncMode,

  /// The database last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The MongoDB engine version. Changing this performs an in-place major version upgrade, which cannot be rolled back.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api': ?api,
      'backend': ?backend,
      'backupEnabled': ?backupEnabled,
      'connectionPassword': ?connectionPassword,
      'connectionPort': ?connectionPort,
      'connectionString': ?connectionString,
      'connectionUser': ?connectionUser,
      'containerStatus': ?containerStatus,
      'cpu': ?cpu,
      'createdAt': ?createdAt,
      'engine': ?engine,
      'error': ?error,
      'hostname': ?hostname,
      'idleTimeoutMinutes': ?idleTimeoutMinutes,
      'idleUntil': ?idleUntil,
      'lastAccessedAt': ?lastAccessedAt,
      'lifecycleState': ?lifecycleState,
      'maintenanceWindowDay': ?maintenanceWindowDay,
      'maintenanceWindowHourUtc': ?maintenanceWindowHourUtc,
      'memory': ?memory,
      'metricsEnabled': ?metricsEnabled,
      'mongoDatabaseId': ?mongoDatabaseId,
      'name': ?name,
      'networkIdleTimeoutSeconds': ?networkIdleTimeoutSeconds,
      'networkIpAllowlists': ?networkIpAllowlists,
      'networkMaxConnections': ?networkMaxConnections,
      'nodePool': ?nodePool,
      'pitr': ?pitr,
      'pitrRetentionDays': ?pitrRetentionDays,
      'projectId': ?projectId,
      'replicas': ?replicas,
      'specification': ?specification,
      'sqlApiAllowedStatements': ?sqlApiAllowedStatements,
      'sqlApiEnabled': ?sqlApiEnabled,
      'sqlApiMaxBytes': ?sqlApiMaxBytes,
      'sqlApiMaxRows': ?sqlApiMaxRows,
      'sqlApiTimeoutSeconds': ?sqlApiTimeoutSeconds,
      'ssl': ?ssl,
      'status': ?status,
      'storage': ?storage,
      'storageAutoscaling': ?storageAutoscaling,
      'storageAutoscalingMaxGb': ?storageAutoscalingMaxGb,
      'storageAutoscalingThresholdPercent': ?storageAutoscalingThresholdPercent,
      'storageClass': ?storageClass,
      'storageMaxGb': ?storageMaxGb,
      'syncMode': ?syncMode,
      'updatedAt': ?updatedAt,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeOptionalInput(map['api'], pulumi.decodeString),
      backend: pulumi.decodeOptionalInput(map['backend'], pulumi.decodeString),
      backupEnabled: pulumi.decodeOptionalInput(
        map['backupEnabled'],
        pulumi.decodeBool,
      ),
      connectionPassword: pulumi.decodeOptionalInput(
        map['connectionPassword'],
        pulumi.decodeString,
      ),
      connectionPort: pulumi.decodeOptionalInput(
        map['connectionPort'],
        pulumi.decodeInt,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      connectionUser: pulumi.decodeOptionalInput(
        map['connectionUser'],
        pulumi.decodeString,
      ),
      containerStatus: pulumi.decodeOptionalInput(
        map['containerStatus'],
        pulumi.decodeString,
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      idleTimeoutMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutMinutes'],
        pulumi.decodeInt,
      ),
      idleUntil: pulumi.decodeOptionalInput(
        map['idleUntil'],
        pulumi.decodeString,
      ),
      lastAccessedAt: pulumi.decodeOptionalInput(
        map['lastAccessedAt'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptionalInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      maintenanceWindowDay: pulumi.decodeOptionalInput(
        map['maintenanceWindowDay'],
        pulumi.decodeString,
      ),
      maintenanceWindowHourUtc: pulumi.decodeOptionalInput(
        map['maintenanceWindowHourUtc'],
        pulumi.decodeInt,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      metricsEnabled: pulumi.decodeOptionalInput(
        map['metricsEnabled'],
        pulumi.decodeBool,
      ),
      mongoDatabaseId: pulumi.decodeOptionalInput(
        map['mongoDatabaseId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkIdleTimeoutSeconds: pulumi.decodeOptionalInput(
        map['networkIdleTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      networkIpAllowlists: pulumi.decodeOptionalInput(
        map['networkIpAllowlists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkMaxConnections: pulumi.decodeOptionalInput(
        map['networkMaxConnections'],
        pulumi.decodeInt,
      ),
      nodePool: pulumi.decodeOptionalInput(
        map['nodePool'],
        pulumi.decodeString,
      ),
      pitr: pulumi.decodeOptionalInput(map['pitr'], pulumi.decodeBool),
      pitrRetentionDays: pulumi.decodeOptionalInput(
        map['pitrRetentionDays'],
        pulumi.decodeInt,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        pulumi.decodeString,
      ),
      sqlApiAllowedStatements: pulumi.decodeOptionalInput(
        map['sqlApiAllowedStatements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sqlApiEnabled: pulumi.decodeOptionalInput(
        map['sqlApiEnabled'],
        pulumi.decodeBool,
      ),
      sqlApiMaxBytes: pulumi.decodeOptionalInput(
        map['sqlApiMaxBytes'],
        pulumi.decodeInt,
      ),
      sqlApiMaxRows: pulumi.decodeOptionalInput(
        map['sqlApiMaxRows'],
        pulumi.decodeInt,
      ),
      sqlApiTimeoutSeconds: pulumi.decodeOptionalInput(
        map['sqlApiTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      ssl: pulumi.decodeOptionalInput(map['ssl'], pulumi.decodeBool),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storage: pulumi.decodeOptionalInput(map['storage'], pulumi.decodeInt),
      storageAutoscaling: pulumi.decodeOptionalInput(
        map['storageAutoscaling'],
        pulumi.decodeBool,
      ),
      storageAutoscalingMaxGb: pulumi.decodeOptionalInput(
        map['storageAutoscalingMaxGb'],
        pulumi.decodeInt,
      ),
      storageAutoscalingThresholdPercent: pulumi.decodeOptionalInput(
        map['storageAutoscalingThresholdPercent'],
        pulumi.decodeInt,
      ),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      storageMaxGb: pulumi.decodeOptionalInput(
        map['storageMaxGb'],
        pulumi.decodeInt,
      ),
      syncMode: pulumi.decodeOptionalInput(
        map['syncMode'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
