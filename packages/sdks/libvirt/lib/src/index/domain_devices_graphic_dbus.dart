// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_graphic_dbus_gl.dart';

class const DomainDevicesGraphicDbus({
  /// Configures the address for the D-Bus connection in the graphics configuration.
  final pulumi.Input<String?>? address,

  /// Sets the OpenGL settings for the D-Bus graphics configuration.
  final pulumi.Input<DomainDevicesGraphicDbusGl?>? gl,

  /// Enables or disables peer-to-peer memory access in D-Bus for graphics.
  final pulumi.Input<String?>? p2p,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'gl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesGraphicDbusGl,
            Map<String, dynamic>
          >(gl, (value) => value.toMap()),
      'p2p': ?p2p,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      gl: pulumi.decodeOptionalObjectInput(
        map['gl'],
        DomainDevicesGraphicDbusGl.fromMap,
      ),
      p2p: pulumi.decodeOptionalInput(map['p2p'], pulumi.decodeString),
    );
  }
}
