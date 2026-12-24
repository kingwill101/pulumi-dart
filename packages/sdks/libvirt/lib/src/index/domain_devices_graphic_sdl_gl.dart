// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicSdlGl({
  /// Configures whether OpenGL support is enabled in SDL graphics settings.
  final pulumi.Input<String?>? enable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': ?enable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeString),
    );
  }
}
