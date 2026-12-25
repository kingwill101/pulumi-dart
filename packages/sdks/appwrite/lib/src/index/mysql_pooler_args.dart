import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_mysql_pooler_mysql_pooler_args_doc}
/// The set of arguments for MysqlPooler.
/// {@endtemplate}
/// {@macro pulumi_index_mysql_pooler_mysql_pooler_args_doc}
class const MysqlPoolerArgs({
  /// The dedicated database ID whose pooler is configured. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// The default pool size per user.
  final pulumi.Input<int?>? defaultPoolSize,

  /// The client-connection ceiling the pooler accepts.
  final pulumi.Input<int?>? maxConnections,

  /// The pool mode. `transaction` returns a connection to the pool after each transaction; `session` holds it for the whole client session.
  final pulumi.Input<String?>? mode,

  /// The CPU limit for the pooler sidecar as a Kubernetes quantity, for example `200m`.
  final pulumi.Input<String?>? poolerCpuLimit,

  /// The CPU request for the pooler sidecar as a Kubernetes quantity, for example `100m`. Defaults to a proportion of the database CPU.
  final pulumi.Input<String?>? poolerCpuRequest,

  /// The memory limit for the pooler sidecar as a Kubernetes quantity, for example `128Mi`.
  final pulumi.Input<String?>? poolerMemoryLimit,

  /// The memory request for the pooler sidecar as a Kubernetes quantity, for example `64Mi`.
  final pulumi.Input<String?>? poolerMemoryRequest,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Whether SELECTs are routed to high availability replicas while writes and locked reads stay on the primary. Only active when the database has replicas.
  final pulumi.Input<bool?>? readWriteSplitting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'defaultPoolSize': ?defaultPoolSize,
      'maxConnections': ?maxConnections,
      'mode': ?mode,
      'poolerCpuLimit': ?poolerCpuLimit,
      'poolerCpuRequest': ?poolerCpuRequest,
      'poolerMemoryLimit': ?poolerMemoryLimit,
      'poolerMemoryRequest': ?poolerMemoryRequest,
      'projectId': ?projectId,
      'readWriteSplitting': ?readWriteSplitting,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      defaultPoolSize: pulumi.decodeOptionalInput(
        map['defaultPoolSize'],
        pulumi.decodeInt,
      ),
      maxConnections: pulumi.decodeOptionalInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      poolerCpuLimit: pulumi.decodeOptionalInput(
        map['poolerCpuLimit'],
        pulumi.decodeString,
      ),
      poolerCpuRequest: pulumi.decodeOptionalInput(
        map['poolerCpuRequest'],
        pulumi.decodeString,
      ),
      poolerMemoryLimit: pulumi.decodeOptionalInput(
        map['poolerMemoryLimit'],
        pulumi.decodeString,
      ),
      poolerMemoryRequest: pulumi.decodeOptionalInput(
        map['poolerMemoryRequest'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      readWriteSplitting: pulumi.decodeOptionalInput(
        map['readWriteSplitting'],
        pulumi.decodeBool,
      ),
    );
  }
}
