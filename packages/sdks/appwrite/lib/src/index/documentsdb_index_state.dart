import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DocumentsdbIndex resources.
class const DocumentsdbIndexState({
  /// The document attributes to index, in order. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? attributes,

  /// The collection ID the index is created on. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? collectionId,

  /// The index creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The database ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseId,

  /// The error reported when the index failed to build.
  final pulumi.Input<String?>? error,

  /// The index key, unique within the collection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? key,

  /// The indexed prefix length per attribute. Positional, matching `attributes`. Changing this forces a new resource to be created.
  final pulumi.Input<List<int>?>? lengths,

  /// The sort order per attribute, `ASC` or `DESC`. Positional, matching `attributes`. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? orders,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The index status: `available`, `processing`, `deleting`, `stuck` or `failed`.
  final pulumi.Input<String?>? status,

  /// The index type, for example `key`, `unique` or `fulltext`. The accepted values depend on the product and the attribute being indexed. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The index last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'collectionId': ?collectionId,
      'createdAt': ?createdAt,
      'databaseId': ?databaseId,
      'error': ?error,
      'key': ?key,
      'lengths': ?lengths,
      'orders': ?orders,
      'projectId': ?projectId,
      'status': ?status,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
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
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      lengths: pulumi.decodeOptionalInput(
        map['lengths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      orders: pulumi.decodeOptionalInput(
        map['orders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
