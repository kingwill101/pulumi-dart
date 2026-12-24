// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_bounding_poly_response.dart';

/// Represents a weak reference to a page element within a document.
class const GoogleCloudDocumentaiV1DocumentPageAnchorPageRefResponse({
  /// Optional. Identifies the bounding polygon of a layout element on the page.
  required final pulumi.Input<GoogleCloudDocumentaiV1BoundingPolyResponse>
  boundingPoly,

  /// Optional. Confidence of detected page element, if applicable. Range `[0, 1]`.
  required final pulumi.Input<double> confidence,

  /// Optional. Deprecated. Use PageRef.bounding_poly instead.
  required final pulumi.Input<String> layoutId,

  /// Optional. The type of the layout element that is being referenced if any.
  required final pulumi.Input<String> layoutType,

  /// Index into the Document.pages element, for example using `Document.pages` to locate the related page element. This field is skipped when its value is the default `0`. See https://developers.google.com/protocol-buffers/docs/proto3#json.
  required final pulumi.Input<String> page,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingPoly':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1BoundingPolyResponse,
            Map<String, dynamic>
          >(boundingPoly, (value) => value.toMap()),
      'confidence': confidence,
      'layoutId': layoutId,
      'layoutType': layoutType,
      'page': page,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingPoly: pulumi.decodeObjectInput(
        map['boundingPoly'],
        GoogleCloudDocumentaiV1BoundingPolyResponse.fromMap,
      ),
      confidence: pulumi.decodeInput(map['confidence'], pulumi.decodeNumber),
      layoutId: pulumi.decodeInput(map['layoutId'], pulumi.decodeString),
      layoutType: pulumi.decodeInput(map['layoutType'], pulumi.decodeString),
      page: pulumi.decodeInput(map['page'], pulumi.decodeString),
    );
  }
}
