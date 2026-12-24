// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicSpiceGl({
  /// Enables or disables OpenGL support for graphical rendering in the Spice channel.
  final pulumi.Input<String?>? enable,

  /// Specifies the render node to be used for OpenGL rendering in the Spice graphical environment.
  final pulumi.Input<String?>? renderNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': ?enable, 'renderNode': ?renderNode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeString),
      renderNode: pulumi.decodeOptionalInput(
        map['renderNode'],
        pulumi.decodeString,
      ),
    );
  }
}
