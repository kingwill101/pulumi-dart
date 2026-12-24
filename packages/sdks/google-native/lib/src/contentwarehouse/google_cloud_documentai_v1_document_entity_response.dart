// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_entity_normalized_value_response.dart';
import 'google_cloud_documentai_v1_document_page_anchor_response.dart';
import 'google_cloud_documentai_v1_document_provenance_response.dart';
import 'google_cloud_documentai_v1_document_text_anchor_response.dart';

/// An entity that could be a phrase in the text or a property that belongs to the document. It is a known entity type, such as a person, an organization, or location.
class const GoogleCloudDocumentaiV1DocumentEntityResponse({
  /// Optional. Confidence of detected Schema entity. Range `[0, 1]`.
  required final pulumi.Input<double> confidence,

  /// Optional. Deprecated. Use `id` field instead.
  required final pulumi.Input<String> mentionId,

  /// Optional. Text value of the entity e.g. `1600 Amphitheatre Pkwy`.
  required final pulumi.Input<String> mentionText,

  /// Optional. Normalized entity value. Absent if the extracted value could not be converted or the type (e.g. address) is not supported for certain parsers. This field is also only populated for certain supported document types.
  required final pulumi.Input<
    GoogleCloudDocumentaiV1DocumentEntityNormalizedValueResponse
  >
  normalizedValue,

  /// Optional. Represents the provenance of this entity wrt. the location on the page where it was found.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageAnchorResponse>
  pageAnchor,

  /// Optional. Entities can be nested to form a hierarchical data structure representing the content in the document.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentEntityResponse>
  >
  properties,

  /// Optional. The history of this annotation.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenanceResponse>
  provenance,

  /// Optional. Whether the entity will be redacted for de-identification purposes.
  required final pulumi.Input<bool> redacted,

  /// Optional. Provenance of the entity. Text anchor indexing into the Document.text.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentTextAnchorResponse>
  textAnchor,

  /// Entity type from a schema e.g. `Address`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidence': confidence,
      'mentionId': mentionId,
      'mentionText': mentionText,
      'normalizedValue':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentEntityNormalizedValueResponse,
            Map<String, dynamic>
          >(normalizedValue, (value) => value.toMap()),
      'pageAnchor':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageAnchorResponse,
            Map<String, dynamic>
          >(pageAnchor, (value) => value.toMap()),
      'properties':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentEntityResponse>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentEntityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provenance':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentProvenanceResponse,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'redacted': redacted,
      'textAnchor':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentTextAnchorResponse,
            Map<String, dynamic>
          >(textAnchor, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidence: pulumi.decodeInput(map['confidence'], pulumi.decodeNumber),
      mentionId: pulumi.decodeInput(map['mentionId'], pulumi.decodeString),
      mentionText: pulumi.decodeInput(map['mentionText'], pulumi.decodeString),
      normalizedValue: pulumi.decodeObjectInput(
        map['normalizedValue'],
        GoogleCloudDocumentaiV1DocumentEntityNormalizedValueResponse.fromMap,
      ),
      pageAnchor: pulumi.decodeObjectInput(
        map['pageAnchor'],
        GoogleCloudDocumentaiV1DocumentPageAnchorResponse.fromMap,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentEntityResponse.fromMap,
        ),
      ),
      provenance: pulumi.decodeObjectInput(
        map['provenance'],
        GoogleCloudDocumentaiV1DocumentProvenanceResponse.fromMap,
      ),
      redacted: pulumi.decodeInput(map['redacted'], pulumi.decodeBool),
      textAnchor: pulumi.decodeObjectInput(
        map['textAnchor'],
        GoogleCloudDocumentaiV1DocumentTextAnchorResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
