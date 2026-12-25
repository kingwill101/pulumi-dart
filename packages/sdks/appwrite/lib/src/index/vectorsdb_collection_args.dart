import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_vectorsdb_collection_vectorsdb_collection_args_doc}
/// The set of arguments for VectorsdbCollection.
/// {@endtemplate}
/// {@macro pulumi_index_vectorsdb_collection_vectorsdb_collection_args_doc}
class const VectorsdbCollectionArgs({
  /// The database ID the collection belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// The embedding dimension every vector in this collection must have. Required, and must match the model producing the embeddings.
  required final pulumi.Input<int> dimension,

  /// Whether document-level permissions are enforced in addition to collection-level ones.
  final pulumi.Input<bool?>? documentSecurity,

  /// Whether the collection is enabled. When disabled it is inaccessible to users but still reachable with an API key. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The collection name.
  final pulumi.Input<String?>? name,

  /// The collection permissions, for example `read("any")` or `write("users")`.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The collection ID. Must be unique within the database. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vectorsdbCollectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'dimension': dimension,
      'documentSecurity': ?documentSecurity,
      'enabled': ?enabled,
      'name': ?name,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'vectorsdbCollectionId': ?vectorsdbCollectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      dimension: pulumi.decodeInput(map['dimension'], pulumi.decodeInt),
      documentSecurity: pulumi.decodeOptionalInput(
        map['documentSecurity'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      vectorsdbCollectionId: pulumi.decodeOptionalInput(
        map['vectorsdbCollectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
