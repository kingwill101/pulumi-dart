// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bounding_poly.dart';

/// Image annotation.
class const ImageAnnotation({
  /// The list of polygons outlining the sensitive regions in the image.
  final pulumi.Input<List<BoundingPoly>?>? boundingPolys,

  /// 0-based index of the image frame. For example, an image frame in a DICOM instance.
  final pulumi.Input<int?>? frameIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingPolys':
          ?pulumi.Input.mapOptionalInputValue<
            List<BoundingPoly>,
            List<Map<String, dynamic>>
          >(
            boundingPolys,
            (value) =>
                pulumi.Input.encodeList<BoundingPoly, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'frameIndex': ?frameIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingPolys: pulumi.decodeOptionalInput(
        map['boundingPolys'],
        (value) => pulumi.decodeObjectList(value, BoundingPoly.fromMap),
      ),
      frameIndex: pulumi.decodeOptionalInput(
        map['frameIndex'],
        pulumi.decodeInt,
      ),
    );
  }
}
