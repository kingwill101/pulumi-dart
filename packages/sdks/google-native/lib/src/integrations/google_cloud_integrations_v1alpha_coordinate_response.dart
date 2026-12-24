// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration detail of coordinate, it used for UI
class const GoogleCloudIntegrationsV1alphaCoordinateResponse({
  /// X axis of the coordinate
  required final pulumi.Input<int> x,

  /// Y axis of the coordinate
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
