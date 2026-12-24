// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesVideoModelAccel({
  /// Enables or disables 2D acceleration for the video device.
  final pulumi.Input<String?>? accel2d,

  /// Enables or disables 3D acceleration for the video device.
  final pulumi.Input<String?>? accel3d,

  /// Defines the render node for the video device's acceleration features.
  final pulumi.Input<String?>? renderNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accel2d': ?accel2d,
      'accel3d': ?accel3d,
      'renderNode': ?renderNode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accel2d: pulumi.decodeOptionalInput(map['accel2d'], pulumi.decodeString),
      accel3d: pulumi.decodeOptionalInput(map['accel3d'], pulumi.decodeString),
      renderNode: pulumi.decodeOptionalInput(
        map['renderNode'],
        pulumi.decodeString,
      ),
    );
  }
}
