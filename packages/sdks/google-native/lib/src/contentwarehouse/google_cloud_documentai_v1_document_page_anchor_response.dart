// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_anchor_page_ref_response.dart';

/// Referencing the visual context of the entity in the Document.pages. Page anchors can be cross-page, consist of multiple bounding polygons and optionally reference specific layout element types.
class const GoogleCloudDocumentaiV1DocumentPageAnchorResponse({
  /// One or more references to visual page elements
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageAnchorPageRefResponse>
  >
  pageRefs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pageRefs':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageAnchorPageRefResponse>,
            List<Map<String, dynamic>>
          >(
            pageRefs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageAnchorPageRefResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pageRefs: pulumi.decodeInput(
        map['pageRefs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageAnchorPageRefResponse.fromMap,
        ),
      ),
    );
  }
}
