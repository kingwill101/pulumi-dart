// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_graphic_sdl_gl.dart';

class const DomainDevicesGraphicSdl({
  /// Sets the display attribute for SDL graphics configuration.
  final pulumi.Input<String?>? display,

  /// Configures whether the SDL graphics output should launch in fullscreen mode.
  final pulumi.Input<String?>? fullScreen,

  /// Sets the OpenGL settings specific to the SDL graphics configuration.
  final pulumi.Input<DomainDevicesGraphicSdlGl?>? gl,

  /// Configures X authentication for the SDL graphics display.
  final pulumi.Input<String?>? xauth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'display': ?display,
      'fullScreen': ?fullScreen,
      'gl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicSdlGl,
            Map<String, dynamic>
          >(gl, (value) => value.toMap()),
      'xauth': ?xauth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      display: pulumi.decodeOptionalInput(map['display'], pulumi.decodeString),
      fullScreen: pulumi.decodeOptionalInput(
        map['fullScreen'],
        pulumi.decodeString,
      ),
      gl: pulumi.decodeOptionalObjectInput(
        map['gl'],
        DomainDevicesGraphicSdlGl.fromMap,
      ),
      xauth: pulumi.decodeOptionalInput(map['xauth'], pulumi.decodeString),
    );
  }
}
