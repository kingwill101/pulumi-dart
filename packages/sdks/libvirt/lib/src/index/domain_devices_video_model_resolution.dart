// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesVideoModelResolution({
  /// Sets the horizontal resolution for the video device model.
  required final pulumi.Input<double> x,

  /// Sets the vertical resolution for the video device model.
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
