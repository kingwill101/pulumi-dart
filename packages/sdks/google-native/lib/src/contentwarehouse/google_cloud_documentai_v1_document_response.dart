// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_entity_relation_response.dart';
import 'google_cloud_documentai_v1_document_entity_response.dart';
import 'google_cloud_documentai_v1_document_page_response.dart';
import 'google_cloud_documentai_v1_document_revision_response.dart';
import 'google_cloud_documentai_v1_document_shard_info_response.dart';
import 'google_cloud_documentai_v1_document_style_response.dart';
import 'google_cloud_documentai_v1_document_text_change_response.dart';
import 'google_rpc_status_response.dart';

/// Document represents the canonical document resource in Document AI. It is an interchange format that provides insights into documents and allows for collaboration between users and Document AI to iterate and optimize for quality.
class const GoogleCloudDocumentaiV1DocumentResponse({
  /// Optional. Inline document content, represented as a stream of bytes. Note: As with all `bytes` fields, protobuffers use a pure binary representation, whereas JSON representations use base64.
  required final pulumi.Input<String> content,

  /// A list of entities detected on Document.text. For document shards, entities in this list may cross shard boundaries.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentEntityResponse>
  >
  entities,

  /// Placeholder. Relationship among Document.entities.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentEntityRelationResponse>
  >
  entityRelations,

  /// Any error that occurred while processing this document.
  required final pulumi.Input<GoogleRpcStatusResponse> error,

  /// An IANA published [media type (MIME type)](https://www.iana.org/assignments/media-types/media-types.xhtml).
  required final pulumi.Input<String> mimeType,

  /// Visual page layout for the Document.
  required final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageResponse>>
  pages,

  /// Placeholder. Revision history of this document.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentRevisionResponse>
  >
  revisions,

  /// Information about the sharding if this document is sharded part of a larger document. If the document is not sharded, this message is not specified.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentShardInfoResponse>
  shardInfo,

  /// Optional. UTF-8 encoded text in reading order from the document.
  required final pulumi.Input<String> text,

  /// Placeholder. A list of text corrections made to Document.text. This is usually used for annotating corrections to OCR mistakes. Text changes for a given revision may not overlap with each other.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentTextChangeResponse>
  >
  textChanges,

  /// Styles for the Document.text.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentStyleResponse>
  >
  textStyles,

  /// Optional. Currently supports Google Cloud Storage URI of the form `gs://bucket_name/object_name`. Object versioning is not supported. For more information, refer to [Google Cloud Storage Request URIs](https://cloud.google.com/storage/docs/reference-uris).
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'entities':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentEntityResponse>,
            List<Map<String, dynamic>>
          >(
            entities,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentEntityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entityRelations':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentEntityRelationResponse>,
            List<Map<String, dynamic>>
          >(
            entityRelations,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentEntityRelationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'error':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'mimeType': mimeType,
      'pages':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageResponse>,
            List<Map<String, dynamic>>
          >(
            pages,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revisions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentRevisionResponse>,
            List<Map<String, dynamic>>
          >(
            revisions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentRevisionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shardInfo':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentShardInfoResponse,
            Map<String, dynamic>
          >(shardInfo, (value) => value.toMap()),
      'text': text,
      'textChanges':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentTextChangeResponse>,
            List<Map<String, dynamic>>
          >(
            textChanges,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentTextChangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'textStyles':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentStyleResponse>,
            List<Map<String, dynamic>>
          >(
            textStyles,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentStyleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      entities: pulumi.decodeInput(
        map['entities'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentEntityResponse.fromMap,
        ),
      ),
      entityRelations: pulumi.decodeInput(
        map['entityRelations'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentEntityRelationResponse.fromMap,
        ),
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        GoogleRpcStatusResponse.fromMap,
      ),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
      pages: pulumi.decodeInput(
        map['pages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageResponse.fromMap,
        ),
      ),
      revisions: pulumi.decodeInput(
        map['revisions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentRevisionResponse.fromMap,
        ),
      ),
      shardInfo: pulumi.decodeObjectInput(
        map['shardInfo'],
        GoogleCloudDocumentaiV1DocumentShardInfoResponse.fromMap,
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      textChanges: pulumi.decodeInput(
        map['textChanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentTextChangeResponse.fromMap,
        ),
      ),
      textStyles: pulumi.decodeInput(
        map['textStyles'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentStyleResponse.fromMap,
        ),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
