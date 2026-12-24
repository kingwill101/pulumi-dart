// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_bounding_poly_response.dart';
import 'google_cloud_documentai_v1_document_text_anchor_response.dart';

/// Visual element describing a layout unit on a page.
class const GoogleCloudDocumentaiV1DocumentPageLayoutResponse({
  /// The bounding polygon for the Layout.
  required final pulumi.Input<GoogleCloudDocumentaiV1BoundingPolyResponse>
  boundingPoly,

  /// Confidence of the current Layout within context of the object this layout is for. e.g. confidence can be for a single token, a table, a visual element, etc. depending on context. Range `[0, 1]`.
  required final pulumi.Input<double> confidence,

  /// Detected orientation for the Layout.
  required final pulumi.Input<String> orientation,

  /// Text anchor indexing into the Document.text.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentTextAnchorResponse>
  textAnchor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingPoly':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1BoundingPolyResponse,
            Map<String, dynamic>
          >(boundingPoly, (value) => value.toMap()),
      'confidence': confidence,
      'orientation': orientation,
      'textAnchor':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentTextAnchorResponse,
            Map<String, dynamic>
          >(textAnchor, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingPoly: pulumi.decodeObjectInput(
        map['boundingPoly'],
        GoogleCloudDocumentaiV1BoundingPolyResponse.fromMap,
      ),
      confidence: pulumi.decodeInput(map['confidence'], pulumi.decodeNumber),
      orientation: pulumi.decodeInput(map['orientation'], pulumi.decodeString),
      textAnchor: pulumi.decodeObjectInput(
        map['textAnchor'],
        GoogleCloudDocumentaiV1DocumentTextAnchorResponse.fromMap,
      ),
    );
  }
}
