import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VectorsdbCollection resources.
class const VectorsdbCollectionState({
  /// Not applicable to VectorsDB collections, which take no typed attribute definitions. Present only so both products share one state shape.
  final pulumi.Input<String?>? attributes,

  /// The collection creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The database ID the collection belongs to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseId,

  /// The embedding dimension every vector in this collection must have. Required, and must match the model producing the embeddings.
  final pulumi.Input<int?>? dimension,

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

  /// The collection last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The collection ID. Must be unique within the database. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vectorsdbCollectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'createdAt': ?createdAt,
      'databaseId': ?databaseId,
      'dimension': ?dimension,
      'documentSecurity': ?documentSecurity,
      'enabled': ?enabled,
      'name': ?name,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'updatedAt': ?updatedAt,
      'vectorsdbCollectionId': ?vectorsdbCollectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      dimension: pulumi.decodeOptionalInput(map['dimension'], pulumi.decodeInt),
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
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      vectorsdbCollectionId: pulumi.decodeOptionalInput(
        map['vectorsdbCollectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
