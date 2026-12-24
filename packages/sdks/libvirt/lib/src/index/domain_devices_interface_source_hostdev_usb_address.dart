// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceHostdevUsbAddress({
  /// Sets the bus identifier where the USB device resides.
  final pulumi.Input<double?>? bus,

  /// Specifies the device identifier corresponding to the USB device.
  final pulumi.Input<double?>? device,

  /// Indicates the port number for the USB device connection.
  final pulumi.Input<String?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bus': ?bus, 'device': ?device, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeNumber),
      device: pulumi.decodeOptionalInput(map['device'], pulumi.decodeNumber),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
    );
  }
}
