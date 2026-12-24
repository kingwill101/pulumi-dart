// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_entity_normalized_value.dart';
import 'google_cloud_documentai_v1_document_page_anchor.dart';
import 'google_cloud_documentai_v1_document_provenance.dart';
import 'google_cloud_documentai_v1_document_text_anchor.dart';

/// An entity that could be a phrase in the text or a property that belongs to the document. It is a known entity type, such as a person, an organization, or location.
class const GoogleCloudDocumentaiV1DocumentEntity({
  /// Optional. Confidence of detected Schema entity. Range `[0, 1]`.
  final pulumi.Input<double?>? confidence,

  /// Optional. Canonical id. This will be a unique value in the entity list for this document.
  final pulumi.Input<String?>? id,

  /// Optional. Deprecated. Use `id` field instead.
  final pulumi.Input<String?>? mentionId,

  /// Optional. Text value of the entity e.g. `1600 Amphitheatre Pkwy`.
  final pulumi.Input<String?>? mentionText,

  /// Optional. Normalized entity value. Absent if the extracted value could not be converted or the type (e.g. address) is not supported for certain parsers. This field is also only populated for certain supported document types.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentEntityNormalizedValue?>?
  normalizedValue,

  /// Optional. Represents the provenance of this entity wrt. the location on the page where it was found.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageAnchor?>? pageAnchor,

  /// Optional. Entities can be nested to form a hierarchical data structure representing the content in the document.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentEntity>?>? properties,

  /// Optional. The history of this annotation.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenance?>? provenance,

  /// Optional. Whether the entity will be redacted for de-identification purposes.
  final pulumi.Input<bool?>? redacted,

  /// Optional. Provenance of the entity. Text anchor indexing into the Document.text.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentTextAnchor?>? textAnchor,

  /// Entity type from a schema e.g. `Address`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidence': ?confidence,
      'id': ?id,
      'mentionId': ?mentionId,
      'mentionText': ?mentionText,
      'normalizedValue':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentEntityNormalizedValue,
            Map<String, dynamic>
          >(normalizedValue, (value) => value.toMap()),
      'pageAnchor':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageAnchor,
            Map<String, dynamic>
          >(pageAnchor, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentEntity>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentEntity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provenance':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentProvenance,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'redacted': ?redacted,
      'textAnchor':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentTextAnchor,
            Map<String, dynamic>
          >(textAnchor, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidence: pulumi.decodeOptionalInput(
        map['confidence'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      mentionId: pulumi.decodeOptionalInput(
        map['mentionId'],
        pulumi.decodeString,
      ),
      mentionText: pulumi.decodeOptionalInput(
        map['mentionText'],
        pulumi.decodeString,
      ),
      normalizedValue: pulumi.decodeOptionalObjectInput(
        map['normalizedValue'],
        GoogleCloudDocumentaiV1DocumentEntityNormalizedValue.fromMap,
      ),
      pageAnchor: pulumi.decodeOptionalObjectInput(
        map['pageAnchor'],
        GoogleCloudDocumentaiV1DocumentPageAnchor.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentEntity.fromMap,
        ),
      ),
      provenance: pulumi.decodeOptionalObjectInput(
        map['provenance'],
        GoogleCloudDocumentaiV1DocumentProvenance.fromMap,
      ),
      redacted: pulumi.decodeOptionalInput(map['redacted'], pulumi.decodeBool),
      textAnchor: pulumi.decodeOptionalObjectInput(
        map['textAnchor'],
        GoogleCloudDocumentaiV1DocumentTextAnchor.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
