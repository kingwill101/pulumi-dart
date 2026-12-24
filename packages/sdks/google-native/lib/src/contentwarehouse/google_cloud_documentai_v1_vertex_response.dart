// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A vertex represents a 2D point in the image. NOTE: the vertex coordinates are in the same scale as the original image.
class const GoogleCloudDocumentaiV1VertexResponse({
  /// X coordinate.
  required final pulumi.Input<int> x,

  /// Y coordinate (starts from the top of the image).
  required final pulumi.Input<int> y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'x': x, 'y': y};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x: pulumi.decodeInput(map['x'], pulumi.decodeInt),
      y: pulumi.decodeInput(map['y'], pulumi.decodeInt),
    );
  }
}
