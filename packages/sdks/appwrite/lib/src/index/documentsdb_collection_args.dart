import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_documentsdb_collection_documentsdb_collection_args_doc}
/// The set of arguments for DocumentsdbCollection.
/// {@endtemplate}
/// {@macro pulumi_index_documentsdb_collection_documentsdb_collection_args_doc}
class const DocumentsdbCollectionArgs({
  /// Typed attribute definitions as a JSON array string, for example `jsonencode([{ key = "slug", type = "string", size = 255, required = true }])`. Applied only when the collection is created. Changing this forces a new resource to be created. An index can only be built on a declared attribute, so declare here anything you intend to index. Not refreshed from the server, so drift on it is not detected.
  final pulumi.Input<String?>? attributes,

  /// The database ID the collection belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// Whether document-level permissions are enforced in addition to collection-level ones.
  final pulumi.Input<bool?>? documentSecurity,

  /// The collection ID. Must be unique within the database. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? documentsdbCollectionId,

  /// Whether the collection is enabled. When disabled it is inaccessible to users but still reachable with an API key. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The collection name.
  final pulumi.Input<String?>? name,

  /// The collection permissions, for example `read("any")` or `write("users")`.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'databaseId': databaseId,
      'documentSecurity': ?documentSecurity,
      'documentsdbCollectionId': ?documentsdbCollectionId,
      'enabled': ?enabled,
      'name': ?name,
      'permissions': ?permissions,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      documentSecurity: pulumi.decodeOptionalInput(
        map['documentSecurity'],
        pulumi.decodeBool,
      ),
      documentsdbCollectionId: pulumi.decodeOptionalInput(
        map['documentsdbCollectionId'],
        pulumi.decodeString,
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
    );
  }
}
