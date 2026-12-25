import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_vectorsdb_vectorsdb_args_doc}
/// The set of arguments for Vectorsdb.
/// {@endtemplate}
/// {@macro pulumi_index_vectorsdb_vectorsdb_args_doc}
class const VectorsdbArgs({
  /// Whether the database is enabled. When disabled it is inaccessible to users but still reachable with an API key. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The database name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The number of high availability replicas on the dedicated backing, excluding the primary.
  final pulumi.Input<int?>? replicas,

  /// The compute specification slug of the dedicated backing, for example `s-1vcpu-1gb`. Omit to use the deployment's shared pool, which requires that one is configured; otherwise this is mandatory.
  final pulumi.Input<String?>? specification,

  /// The replication sync mode of the dedicated backing. One of `async`, `sync` or `quorum`. Only meaningful when `replicas` is greater than 0.
  final pulumi.Input<String?>? syncMode,

  /// The database ID. Must be unique within the project. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vectorsdbId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': ?name,
      'projectId': ?projectId,
      'replicas': ?replicas,
      'specification': ?specification,
      'syncMode': ?syncMode,
      'vectorsdbId': ?vectorsdbId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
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
      syncMode: pulumi.decodeOptionalInput(
        map['syncMode'],
        pulumi.decodeString,
      ),
      vectorsdbId: pulumi.decodeOptionalInput(
        map['vectorsdbId'],
        pulumi.decodeString,
      ),
    );
  }
}
