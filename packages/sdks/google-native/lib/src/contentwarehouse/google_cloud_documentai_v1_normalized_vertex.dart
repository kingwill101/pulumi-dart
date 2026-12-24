// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A vertex represents a 2D point in the image. NOTE: the normalized vertex coordinates are relative to the original image and range from 0 to 1.
class const GoogleCloudDocumentaiV1NormalizedVertex({
  /// X coordinate.
  final pulumi.Input<double?>? x,

  /// Y coordinate (starts from the top of the image).
  final pulumi.Input<double?>? y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'x': ?x, 'y': ?y};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x: pulumi.decodeOptionalInput(map['x'], pulumi.decodeNumber),
      y: pulumi.decodeOptionalInput(map['y'], pulumi.decodeNumber),
    );
  }
}
