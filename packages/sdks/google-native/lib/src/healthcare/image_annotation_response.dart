// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bounding_poly_response.dart';

/// Image annotation.
class const ImageAnnotationResponse({
  /// The list of polygons outlining the sensitive regions in the image.
  required final pulumi.Input<List<BoundingPolyResponse>> boundingPolys,

  /// 0-based index of the image frame. For example, an image frame in a DICOM instance.
  required final pulumi.Input<int> frameIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingPolys':
          pulumi.Input.mapInputValue<
            List<BoundingPolyResponse>,
            List<Map<String, dynamic>>
          >(
            boundingPolys,
            (value) =>
                pulumi.Input.encodeList<
                  BoundingPolyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frameIndex': frameIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingPolys: pulumi.decodeInput(
        map['boundingPolys'],
        (value) => pulumi.decodeObjectList(value, BoundingPolyResponse.fromMap),
      ),
      frameIndex: pulumi.decodeInput(map['frameIndex'], pulumi.decodeInt),
    );
  }
}
