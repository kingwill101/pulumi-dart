// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_knowledge_types_item_dialogflow_v2beta1.dart';

/// {@template pulumi_dialogflow_v2beta1_document_dialogflow_v2beta1_args_doc}
/// The set of arguments for Document.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2beta1_document_dialogflow_v2beta1_args_doc}
class const DocumentDialogflowV2beta1Args({
  /// The raw content of the document. This field is only permitted for EXTRACTIVE_QA and FAQ knowledge types. Note: This field is in the process of being deprecated, please use raw_content instead.
  final pulumi.Input<String?>? content,

  /// The URI where the file content is located. For documents stored in Google Cloud Storage, these URIs must have the form `gs:///`. NOTE: External URLs must correspond to public webpages, i.e., they must be indexed by Google Search. In particular, URLs for showing documents in Google Cloud Storage (i.e. the URL in your browser) are not supported. Instead use the `gs://` format URI described above.
  final pulumi.Input<String?>? contentUri,

  /// The display name of the document. The name must be 1024 bytes or less; otherwise, the creation request fails.
  required final pulumi.Input<String> displayName,

  /// Optional. If true, we try to automatically reload the document every day (at a time picked by the system). If false or unspecified, we don't try to automatically reload the document. Currently you can only enable automatic reload for documents sourced from a public url, see `source` field for the source types. Reload status can be tracked in `latest_reload_status`. If a reload fails, we will keep the document unchanged. If a reload fails with internal errors, the system will try to reload the document on the next day. If a reload fails with non-retriable errors (e.g. PERMISSION_DENIED), the system will not try to reload the document anymore. You need to manually reload the document successfully by calling `ReloadDocument` and clear the errors.
  final pulumi.Input<bool?>? enableAutoReload,

  /// Whether to import custom metadata from Google Cloud Storage. Only valid when the document source is Google Cloud Storage URI.
  final pulumi.Input<bool?>? importGcsCustomMetadata,
  required final pulumi.Input<String> knowledgeBaseId,

  /// The knowledge type of document content.
  required final pulumi.Input<List<DocumentKnowledgeTypesItemDialogflowV2beta1>>
  knowledgeTypes,
  final pulumi.Input<String?>? location,

  /// Optional. Metadata for the document. The metadata supports arbitrary key-value pairs. Suggested use cases include storing a document's title, an external URL distinct from the document's content_uri, etc. The max size of a `key` or a `value` of the metadata is 1024 bytes.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The MIME type of this document.
  required final pulumi.Input<String> mimeType,

  /// Optional. The document resource name. The name must be empty when creating a document. Format: `projects//locations//knowledgeBases//documents/`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The raw content of the document. This field is only permitted for EXTRACTIVE_QA and FAQ knowledge types.
  final pulumi.Input<String?>? rawContent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'contentUri': ?contentUri,
      'displayName': displayName,
      'enableAutoReload': ?enableAutoReload,
      'importGcsCustomMetadata': ?importGcsCustomMetadata,
      'knowledgeBaseId': knowledgeBaseId,
      'knowledgeTypes':
          pulumi.Input.mapInputValue<
            List<DocumentKnowledgeTypesItemDialogflowV2beta1>,
            List<String>
          >(
            knowledgeTypes,
            (value) =>
                pulumi.Input.encodeList<
                  DocumentKnowledgeTypesItemDialogflowV2beta1,
                  String
                >(value, (value) => value.wireValue),
          ),
      'location': ?location,
      'metadata': ?metadata,
      'mimeType': mimeType,
      'name': ?name,
      'project': ?project,
      'rawContent': ?rawContent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentUri: pulumi.decodeOptionalInput(
        map['contentUri'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enableAutoReload: pulumi.decodeOptionalInput(
        map['enableAutoReload'],
        pulumi.decodeBool,
      ),
      importGcsCustomMetadata: pulumi.decodeOptionalInput(
        map['importGcsCustomMetadata'],
        pulumi.decodeBool,
      ),
      knowledgeBaseId: pulumi.decodeInput(
        map['knowledgeBaseId'],
        pulumi.decodeString,
      ),
      knowledgeTypes: pulumi.decodeInput(
        map['knowledgeTypes'],
        (value) => pulumi.decodeEnumList(
          value,
          DocumentKnowledgeTypesItemDialogflowV2beta1.fromValue,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rawContent: pulumi.decodeOptionalInput(
        map['rawContent'],
        pulumi.decodeString,
      ),
    );
  }
}
