// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_text_anchor_text_segment.dart';

/// Text reference indexing into the Document.text.
class const GoogleCloudDocumentaiV1DocumentTextAnchor({
  /// Contains the content of the text span so that users do not have to look it up in the text_segments. It is always populated for formFields.
  final pulumi.Input<String?>? content,

  /// The text segments from the Document.text.
  final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentTextAnchorTextSegment>?
  >?
  textSegments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'textSegments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentTextAnchorTextSegment>,
            List<Map<String, dynamic>>
          >(
            textSegments,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentTextAnchorTextSegment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      textSegments: pulumi.decodeOptionalInput(
        map['textSegments'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentTextAnchorTextSegment.fromMap,
        ),
      ),
    );
  }
}
