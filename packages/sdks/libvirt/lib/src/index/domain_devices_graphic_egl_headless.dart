// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_graphic_egl_headless_gl.dart';

class const DomainDevicesGraphicEglHeadless({
  /// Sets OpenGL configuration options for the headless EGL graphics display.
  final pulumi.Input<DomainDevicesGraphicEglHeadlessGl?>? gl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicEglHeadlessGl,
            Map<String, dynamic>
          >(gl, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gl: pulumi.decodeOptionalObjectInput(
        map['gl'],
        DomainDevicesGraphicEglHeadlessGl.fromMap,
      ),
    );
  }
}
