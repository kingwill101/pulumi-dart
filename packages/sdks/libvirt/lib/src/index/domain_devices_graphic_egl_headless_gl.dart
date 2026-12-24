// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicEglHeadlessGl({
  /// Specifies the render node for the headless EGL graphics OpenGL settings.
  final pulumi.Input<String?>? renderNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'renderNode': ?renderNode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      renderNode: pulumi.decodeOptionalInput(
        map['renderNode'],
        pulumi.decodeString,
      ),
    );
  }
}
