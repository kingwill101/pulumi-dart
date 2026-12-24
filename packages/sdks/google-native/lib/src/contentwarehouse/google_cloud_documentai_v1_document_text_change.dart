// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_provenance.dart';
import 'google_cloud_documentai_v1_document_text_anchor.dart';

/// This message is used for text changes aka. OCR corrections.
class const GoogleCloudDocumentaiV1DocumentTextChange({
  /// The text that replaces the text identified in the `text_anchor`.
  final pulumi.Input<String?>? changedText,

  /// The history of this annotation.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentProvenance>?>?
  provenance,

  /// Provenance of the correction. Text anchor indexing into the Document.text. There can only be a single `TextAnchor.text_segments` element. If the start and end index of the text segment are the same, the text change is inserted before that index.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentTextAnchor?>? textAnchor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changedText': ?changedText,
      'provenance':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentProvenance>,
            List<Map<String, dynamic>>
          >(
            provenance,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentProvenance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'textAnchor':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentTextAnchor,
            Map<String, dynamic>
          >(textAnchor, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changedText: pulumi.decodeOptionalInput(
        map['changedText'],
        pulumi.decodeString,
      ),
      provenance: pulumi.decodeOptionalInput(
        map['provenance'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentProvenance.fromMap,
        ),
      ),
      textAnchor: pulumi.decodeOptionalObjectInput(
        map['textAnchor'],
        GoogleCloudDocumentaiV1DocumentTextAnchor.fromMap,
      ),
    );
  }
}
