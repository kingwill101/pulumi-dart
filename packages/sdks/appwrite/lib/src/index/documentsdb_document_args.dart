import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_documentsdb_document_documentsdb_document_args_doc}
/// The set of arguments for DocumentsdbDocument.
/// {@endtemplate}
/// {@macro pulumi_index_documentsdb_document_documentsdb_document_args_doc}
class const DocumentsdbDocumentArgs({
  /// The collection ID the document belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> collectionId,

  /// The document body as a JSON object string, for example `jsonencode({ title = "Hello" })`. Only the keys present here are tracked, so fields written by other clients do not show as drift.
  required final pulumi.Input<String> data,

  /// The database ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// The document ID. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? documentsdbDocumentId,

  /// The document permissions. Only enforced when the collection has `documentSecurity` enabled.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'data': data,
      'databaseId': databaseId,
      'documentsdbDocumentId': ?documentsdbDocumentId,
      'permissions': ?permissions,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      documentsdbDocumentId: pulumi.decodeOptionalInput(
        map['documentsdbDocumentId'],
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
    );
  }
}
