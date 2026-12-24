// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_controller_usb_master.dart';

class const DomainDevicesControllerUsb({
  /// Specifies the master configuration for the USB controller device.
  final pulumi.Input<DomainDevicesControllerUsbMaster?>? master,

  /// Configures the number of ports available on the USB controller device.
  final pulumi.Input<double?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'master':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerUsbMaster,
            Map<String, dynamic>
          >(master, (value) => value.toMap()),
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      master: pulumi.decodeOptionalObjectInput(
        map['master'],
        DomainDevicesControllerUsbMaster.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
    );
  }
}
