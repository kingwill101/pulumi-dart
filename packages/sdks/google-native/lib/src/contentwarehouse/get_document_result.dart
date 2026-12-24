// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_property_response.dart';
import 'google_cloud_documentai_v1_document_response.dart';

/// Result data returned by getDocument.
class const GetDocumentResult({
  /// Document AI format to save the structured content, including OCR.
  final GoogleCloudDocumentaiV1DocumentResponse? cloudAiDocument,

  /// Indicates the category (image, audio, video etc.) of the original content.
  final String? contentCategory,

  /// The time when the document is created.
  final String? createTime,

  /// The user who creates the document.
  final String? creator,

  /// Display name of the document given by the user. This name will be displayed in the UI. Customer can populate this field with the name of the document. This differs from the 'title' field as 'title' is optional and stores the top heading in the document.
  final String? displayName,

  /// Uri to display the document, for example, in the UI.
  final String? displayUri,

  /// If linked to a Collection with RetentionPolicy, the date when the document becomes mutable.
  final String? dispositionTime,

  /// The Document schema name. Format: projects/{project_number}/locations/{location}/documentSchemas/{document_schema_id}.
  final String? documentSchemaName,

  /// Raw document content.
  final String? inlineRawDocument,

  /// Indicates if the document has a legal hold on it.
  final bool? legalHold,

  /// The resource name of the document. Format: projects/{project_number}/locations/{location}/documents/{document_id}. The name is ignored when creating a document.
  final String? name,

  /// Other document format, such as PPTX, XLXS
  final String? plainText,

  /// List of values that are user supplied metadata.
  final List<GoogleCloudContentwarehouseV1PropertyResponse>? properties,

  /// This is used when DocAI was not used to load the document and parsing/ extracting is needed for the inline_raw_document. For example, if inline_raw_document is the byte representation of a PDF file, then this should be set to: RAW_DOCUMENT_FILE_TYPE_PDF.
  final String? rawDocumentFileType,

  /// Raw document file in Cloud Storage path.
  final String? rawDocumentPath,

  /// The reference ID set by customers. Must be unique per project and location.
  final String? referenceId,

  /// If true, text extraction will not be performed.
  final bool? textExtractionDisabled,

  /// If true, text extraction will be performed.
  final bool? textExtractionEnabled,

  /// Title that describes the document. This can be the top heading or text that describes the document.
  final String? title,

  /// The time when the document is last updated.
  final String? updateTime,

  /// The user who lastly updates the document.
  final String? updater,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAiDocument': ?cloudAiDocument?.toMap(),
      'contentCategory': ?contentCategory,
      'createTime': ?createTime,
      'creator': ?creator,
      'displayName': ?displayName,
      'displayUri': ?displayUri,
      'dispositionTime': ?dispositionTime,
      'documentSchemaName': ?documentSchemaName,
      'inlineRawDocument': ?inlineRawDocument,
      'legalHold': ?legalHold,
      'name': ?name,
      'plainText': ?plainText,
      'properties': ?switch (properties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudContentwarehouseV1PropertyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'rawDocumentFileType': ?rawDocumentFileType,
      'rawDocumentPath': ?rawDocumentPath,
      'referenceId': ?referenceId,
      'textExtractionDisabled': ?textExtractionDisabled,
      'textExtractionEnabled': ?textExtractionEnabled,
      'title': ?title,
      'updateTime': ?updateTime,
      'updater': ?updater,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAiDocument: pulumi.decodeNullableObject(
        map['cloudAiDocument'],
        GoogleCloudDocumentaiV1DocumentResponse.fromMap,
      ),
      contentCategory: pulumi.decodeOptional(
        map['contentCategory'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      displayUri: pulumi.decodeOptional(map['displayUri'], pulumi.decodeString),
      dispositionTime: pulumi.decodeOptional(
        map['dispositionTime'],
        pulumi.decodeString,
      ),
      documentSchemaName: pulumi.decodeOptional(
        map['documentSchemaName'],
        pulumi.decodeString,
      ),
      inlineRawDocument: pulumi.decodeOptional(
        map['inlineRawDocument'],
        pulumi.decodeString,
      ),
      legalHold: pulumi.decodeOptional(map['legalHold'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plainText: pulumi.decodeOptional(map['plainText'], pulumi.decodeString),
      properties: pulumi.decodeOptional(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1PropertyResponse.fromMap,
        ),
      ),
      rawDocumentFileType: pulumi.decodeOptional(
        map['rawDocumentFileType'],
        pulumi.decodeString,
      ),
      rawDocumentPath: pulumi.decodeOptional(
        map['rawDocumentPath'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeOptional(
        map['referenceId'],
        pulumi.decodeString,
      ),
      textExtractionDisabled: pulumi.decodeOptional(
        map['textExtractionDisabled'],
        pulumi.decodeBool,
      ),
      textExtractionEnabled: pulumi.decodeOptional(
        map['textExtractionEnabled'],
        pulumi.decodeBool,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      updater: pulumi.decodeOptional(map['updater'], pulumi.decodeString),
    );
  }
}
