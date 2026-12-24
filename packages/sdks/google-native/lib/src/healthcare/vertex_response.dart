// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A 2D coordinate in an image. The origin is the top-left.
class const VertexResponse({
  /// X coordinate.
  required final pulumi.Input<double> x,

  /// Y coordinate.
  required final pulumi.Input<double> y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'x': x, 'y': y};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x: pulumi.decodeInput(map['x'], pulumi.decodeNumber),
      y: pulumi.decodeInput(map['y'], pulumi.decodeNumber),
    );
  }
}
