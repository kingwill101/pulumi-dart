// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// 2D normalized coordinates. Default: `{0.0, 0.0}`
class const NormalizedCoordinate({
  /// Normalized x coordinate.
  final pulumi.Input<double?>? x,

  /// Normalized y coordinate.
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
