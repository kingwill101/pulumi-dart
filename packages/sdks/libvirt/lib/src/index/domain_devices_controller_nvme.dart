// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesControllerNvme({
  /// Sets the serial number for the NVMe controller device.
  final pulumi.Input<String?>? serial,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serial': ?serial};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serial: pulumi.decodeOptionalInput(map['serial'], pulumi.decodeString),
    );
  }
}
