import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_documentsdb_index_documentsdb_index_args_doc}
/// The set of arguments for DocumentsdbIndex.
/// {@endtemplate}
/// {@macro pulumi_index_documentsdb_index_documentsdb_index_args_doc}
class const DocumentsdbIndexArgs({
  /// The document attributes to index, in order. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> attributes,

  /// The collection ID the index is created on. Changing this forces a new resource to be created.
  required final pulumi.Input<String> collectionId,

  /// The database ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// The index key, unique within the collection. Changing this forces a new resource to be created.
  required final pulumi.Input<String> key,

  /// The indexed prefix length per attribute. Positional, matching `attributes`. Changing this forces a new resource to be created.
  final pulumi.Input<List<int>?>? lengths,

  /// The sort order per attribute, `ASC` or `DESC`. Positional, matching `attributes`. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? orders,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The index type, for example `key`, `unique` or `fulltext`. The accepted values depend on the product and the attribute being indexed. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': attributes,
      'collectionId': collectionId,
      'databaseId': databaseId,
      'key': key,
      'lengths': ?lengths,
      'orders': ?orders,
      'projectId': ?projectId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
