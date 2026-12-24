// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_bounding_poly.dart';
import 'google_cloud_documentai_v1_document_page_anchor_page_ref_layout_type.dart';

/// Represents a weak reference to a page element within a document.
class const GoogleCloudDocumentaiV1DocumentPageAnchorPageRef({
  /// Optional. Identifies the bounding polygon of a layout element on the page.
  final pulumi.Input<GoogleCloudDocumentaiV1BoundingPoly?>? boundingPoly,

  /// Optional. Confidence of detected page element, if applicable. Range `[0, 1]`.
  final pulumi.Input<double?>? confidence,

  /// Optional. Deprecated. Use PageRef.bounding_poly instead.
  final pulumi.Input<String?>? layoutId,

  /// Optional. The type of the layout element that is being referenced if any.
  final pulumi.Input<
    GoogleCloudDocumentaiV1DocumentPageAnchorPageRefLayoutType?
  >?
  layoutType,

  /// Index into the Document.pages element, for example using `Document.pages` to locate the related page element. This field is skipped when its value is the default `0`. See https://developers.google.com/protocol-buffers/docs/proto3#json.
  required final pulumi.Input<String> page,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingPoly':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1BoundingPoly,
            Map<String, dynamic>
          >(boundingPoly, (value) => value.toMap()),
      'confidence': ?confidence,
      'layoutId': ?layoutId,
      'layoutType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageAnchorPageRefLayoutType,
            String
          >(layoutType, (value) => value.wireValue),
      'page': page,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingPoly: pulumi.decodeOptionalObjectInput(
        map['boundingPoly'],
        GoogleCloudDocumentaiV1BoundingPoly.fromMap,
      ),
      confidence: pulumi.decodeOptionalInput(
        map['confidence'],
        pulumi.decodeNumber,
      ),
      layoutId: pulumi.decodeOptionalInput(
        map['layoutId'],
        pulumi.decodeString,
      ),
      layoutType: pulumi.decodeEnumOptionalInput(
        map['layoutType'],
        GoogleCloudDocumentaiV1DocumentPageAnchorPageRefLayoutType.fromValue,
      ),
      page: pulumi.decodeInput(map['page'], pulumi.decodeString),
    );
  }
}
