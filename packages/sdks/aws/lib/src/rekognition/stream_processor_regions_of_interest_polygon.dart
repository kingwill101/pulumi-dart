// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamProcessorRegionsOfInterestPolygon({
  /// Value of the X coordinate for a point on a Polygon.
  final pulumi.Input<double?>? x,

  /// Value of the Y coordinate for a point on a Polygon.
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
