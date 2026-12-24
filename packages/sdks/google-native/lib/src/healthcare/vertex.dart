// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A 2D coordinate in an image. The origin is the top-left.
class const Vertex({
  /// X coordinate.
  final pulumi.Input<double?>? x,

  /// Y coordinate.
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
