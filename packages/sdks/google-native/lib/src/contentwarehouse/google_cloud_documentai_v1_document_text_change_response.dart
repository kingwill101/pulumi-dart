// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_provenance_response.dart';
import 'google_cloud_documentai_v1_document_text_anchor_response.dart';

/// This message is used for text changes aka. OCR corrections.
class const GoogleCloudDocumentaiV1DocumentTextChangeResponse({
  /// The text that replaces the text identified in the `text_anchor`.
  required final pulumi.Input<String> changedText,

  /// The history of this annotation.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentProvenanceResponse>
  >
  provenance,

  /// Provenance of the correction. Text anchor indexing into the Document.text. There can only be a single `TextAnchor.text_segments` element. If the start and end index of the text segment are the same, the text change is inserted before that index.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentTextAnchorResponse>
  textAnchor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changedText': changedText,
      'provenance':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentProvenanceResponse>,
            List<Map<String, dynamic>>
          >(
            provenance,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentProvenanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'textAnchor':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentTextAnchorResponse,
            Map<String, dynamic>
          >(textAnchor, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changedText: pulumi.decodeInput(map['changedText'], pulumi.decodeString),
      provenance: pulumi.decodeInput(
        map['provenance'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentProvenanceResponse.fromMap,
        ),
      ),
      textAnchor: pulumi.decodeObjectInput(
        map['textAnchor'],
        GoogleCloudDocumentaiV1DocumentTextAnchorResponse.fromMap,
      ),
    );
  }
}
