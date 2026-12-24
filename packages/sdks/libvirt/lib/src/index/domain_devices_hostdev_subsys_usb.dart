// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_usb_source.dart';

class const DomainDevicesHostdevSubsysUsb({
  /// Specifies the source attributes for the USB subsystem device, detailing its origin.
  final pulumi.Input<DomainDevicesHostdevSubsysUsbSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysUsbSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesHostdevSubsysUsbSource.fromMap,
      ),
    );
  }
}
