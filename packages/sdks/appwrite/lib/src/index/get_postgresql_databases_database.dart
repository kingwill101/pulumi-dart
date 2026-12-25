import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPostgresqlDatabasesDatabase({
  /// The allocated CPU in millicores.
  required final pulumi.Input<int> cpu,

  /// The creation timestamp in ISO 8601 format.
  required final pulumi.Input<String> createdAt,

  /// The database engine.
  required final pulumi.Input<String> engine,

  /// The hostname to connect to.
  required final pulumi.Input<String> hostname,

  /// The database ID.
  required final pulumi.Input<String> id,

  /// The allocated memory in MB.
  required final pulumi.Input<int> memory,

  /// The database display name.
  required final pulumi.Input<String> name,

  /// The number of high availability replicas.
  required final pulumi.Input<int> replicas,

  /// The compute specification slug.
  required final pulumi.Input<String> specification,

  /// The database status.
  required final pulumi.Input<String> status,

  /// The allocated storage in GB.
  required final pulumi.Input<int> storage,

  /// The last update timestamp in ISO 8601 format.
  required final pulumi.Input<String> updatedAt,

  /// The engine version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'createdAt': createdAt,
      'engine': engine,
      'hostname': hostname,
      'id': id,
      'memory': memory,
      'name': name,
      'replicas': replicas,
      'specification': specification,
      'status': status,
      'storage': storage,
      'updatedAt': updatedAt,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeInt),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      replicas: pulumi.decodeInput(map['replicas'], pulumi.decodeInt),
      specification: pulumi.decodeInput(
        map['specification'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      storage: pulumi.decodeInput(map['storage'], pulumi.decodeInt),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
