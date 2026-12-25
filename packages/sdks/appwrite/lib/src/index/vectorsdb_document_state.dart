import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VectorsdbDocument resources.
class const VectorsdbDocumentState({
  /// The collection ID the document belongs to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? collectionId,

  /// The document creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The document body as a JSON object string, for example `jsonencode({ title = "Hello" })`. A VectorsDB document carries its embedding, which must have exactly the collection's `dimension` values. Only the keys present here are tracked, so fields written by other clients do not show as drift.
  final pulumi.Input<String?>? data,

  /// The database ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseId,

  /// The document permissions. Only enforced when the collection has `documentSecurity` enabled.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The document last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The document ID. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vectorsdbDocumentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': ?collectionId,
      'createdAt': ?createdAt,
      'data': ?data,
      'databaseId': ?databaseId,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'updatedAt': ?updatedAt,
      'vectorsdbDocumentId': ?vectorsdbDocumentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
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
      vectorsdbDocumentId: pulumi.decodeOptionalInput(
        map['vectorsdbDocumentId'],
        pulumi.decodeString,
      ),
    );
  }
}
