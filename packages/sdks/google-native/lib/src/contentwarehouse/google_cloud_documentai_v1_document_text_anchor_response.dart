// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_text_anchor_text_segment_response.dart';

/// Text reference indexing into the Document.text.
class const GoogleCloudDocumentaiV1DocumentTextAnchorResponse({
  /// Contains the content of the text span so that users do not have to look it up in the text_segments. It is always populated for formFields.
  required final pulumi.Input<String> content,

  /// The text segments from the Document.text.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentTextAnchorTextSegmentResponse>
  >
  textSegments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'textSegments':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentTextAnchorTextSegmentResponse>,
            List<Map<String, dynamic>>
          >(
            textSegments,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentTextAnchorTextSegmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      textSegments: pulumi.decodeInput(
        map['textSegments'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentTextAnchorTextSegmentResponse.fromMap,
        ),
      ),
    );
  }
}
