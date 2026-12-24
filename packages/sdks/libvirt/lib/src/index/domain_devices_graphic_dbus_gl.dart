// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicDbusGl({
  /// Configures whether OpenGL support is enabled in the D-Bus graphics settings.
  final pulumi.Input<String?>? enable,

  /// Sets the render node for OpenGL in the D-Bus graphics configuration.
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
