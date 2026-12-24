// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_document_reload_status_response.dart';

/// Result data returned by getDocument.
class const GetDocumentDialogflowV2beta1Result({
  /// The raw content of the document. This field is only permitted for EXTRACTIVE_QA and FAQ knowledge types. Note: This field is in the process of being deprecated, please use raw_content instead.
  final String? content,

  /// The URI where the file content is located. For documents stored in Google Cloud Storage, these URIs must have the form `gs:///`. NOTE: External URLs must correspond to public webpages, i.e., they must be indexed by Google Search. In particular, URLs for showing documents in Google Cloud Storage (i.e. the URL in your browser) are not supported. Instead use the `gs://` format URI described above.
  final String? contentUri,

  /// The display name of the document. The name must be 1024 bytes or less; otherwise, the creation request fails.
  final String? displayName,

  /// Optional. If true, we try to automatically reload the document every day (at a time picked by the system). If false or unspecified, we don't try to automatically reload the document. Currently you can only enable automatic reload for documents sourced from a public url, see `source` field for the source types. Reload status can be tracked in `latest_reload_status`. If a reload fails, we will keep the document unchanged. If a reload fails with internal errors, the system will try to reload the document on the next day. If a reload fails with non-retriable errors (e.g. PERMISSION_DENIED), the system will not try to reload the document anymore. You need to manually reload the document successfully by calling `ReloadDocument` and clear the errors.
  final bool? enableAutoReload,

  /// The knowledge type of document content.
  final List<String>? knowledgeTypes,

  /// The time and status of the latest reload. This reload may have been triggered automatically or manually and may not have succeeded.
  final GoogleCloudDialogflowV2beta1DocumentReloadStatusResponse?
  latestReloadStatus,

  /// Optional. Metadata for the document. The metadata supports arbitrary key-value pairs. Suggested use cases include storing a document's title, an external URL distinct from the document's content_uri, etc. The max size of a `key` or a `value` of the metadata is 1024 bytes.
  final Map<String, String>? metadata,

  /// The MIME type of this document.
  final String? mimeType,

  /// Optional. The document resource name. The name must be empty when creating a document. Format: `projects//locations//knowledgeBases//documents/`.
  final String? name,

  /// The raw content of the document. This field is only permitted for EXTRACTIVE_QA and FAQ knowledge types.
  final String? rawContent,

  /// The current state of the document.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'contentUri': ?contentUri,
      'displayName': ?displayName,
      'enableAutoReload': ?enableAutoReload,
      'knowledgeTypes': ?knowledgeTypes,
      'latestReloadStatus': ?latestReloadStatus?.toMap(),
      'metadata': ?metadata,
      'mimeType': ?mimeType,
      'name': ?name,
      'rawContent': ?rawContent,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      contentUri: pulumi.decodeOptional(map['contentUri'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableAutoReload: pulumi.decodeOptional(
        map['enableAutoReload'],
        pulumi.decodeBool,
      ),
      knowledgeTypes: pulumi.decodeOptional(
        map['knowledgeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      latestReloadStatus: pulumi.decodeNullableObject(
        map['latestReloadStatus'],
        GoogleCloudDialogflowV2beta1DocumentReloadStatusResponse.fromMap,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mimeType: pulumi.decodeOptional(map['mimeType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rawContent: pulumi.decodeOptional(map['rawContent'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
