import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Documentsdb resources.
class const DocumentsdbState({
  /// The database creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The database ID. Must be unique within the project. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? documentsdbId,

  /// Whether the database is enabled. When disabled it is inaccessible to users but still reachable with an API key. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The engine the dedicated backing runs on. Empty when the database has no dedicated backing.
  final pulumi.Input<String?>? engine,

  /// The database name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The number of high availability replicas on the dedicated backing, excluding the primary.
  final pulumi.Input<int?>? replicas,

  /// The compute specification slug of the dedicated backing, for example `s-1vcpu-1gb`. Omit to use the deployment's shared pool, which requires that one is configured; otherwise this is mandatory.
  final pulumi.Input<String?>? specification,

  /// The dedicated backing's lifecycle status. Empty when the database has no dedicated backing.
  final pulumi.Input<String?>? status,

  /// The replication sync mode of the dedicated backing. One of `async`, `sync` or `quorum`. Only meaningful when `replicas` is greater than 0.
  final pulumi.Input<String?>? syncMode,

  /// The database type reported by the server.
  final pulumi.Input<String?>? type,

  /// The database last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'documentsdbId': ?documentsdbId,
      'enabled': ?enabled,
      'engine': ?engine,
      'name': ?name,
      'projectId': ?projectId,
      'replicas': ?replicas,
      'specification': ?specification,
      'status': ?status,
      'syncMode': ?syncMode,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      documentsdbId: pulumi.decodeOptionalInput(
        map['documentsdbId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      syncMode: pulumi.decodeOptionalInput(
        map['syncMode'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
