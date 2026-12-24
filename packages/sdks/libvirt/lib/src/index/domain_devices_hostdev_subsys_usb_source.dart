// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_usb_source_address.dart';
import 'domain_devices_hostdev_subsys_usb_source_product.dart';
import 'domain_devices_hostdev_subsys_usb_source_vendor.dart';

class const DomainDevicesHostdevSubsysUsbSource({
  /// Defines the address configuration for the USB subsystem source.
  final pulumi.Input<DomainDevicesHostdevSubsysUsbSourceAddress?>? address,

  /// Controls whether the guest can reset the USB device.
  final pulumi.Input<String?>? guestReset,

  /// Identifies the vendor of the USB device.
  final pulumi.Input<DomainDevicesHostdevSubsysUsbSourceProduct?>? product,

  /// Configures the startup policy for the USB subsystem device.
  final pulumi.Input<String?>? startUpPolicy,

  /// Identifies the vendor of the USB device.
  final pulumi.Input<DomainDevicesHostdevSubsysUsbSourceVendor?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysUsbSourceAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'guestReset': ?guestReset,
      'product':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysUsbSourceProduct,
            Map<String, dynamic>
          >(product, (value) => value.toMap()),
      'startUpPolicy': ?startUpPolicy,
      'vendor':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysUsbSourceVendor,
            Map<String, dynamic>
          >(vendor, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesHostdevSubsysUsbSourceAddress.fromMap,
      ),
      guestReset: pulumi.decodeOptionalInput(
        map['guestReset'],
        pulumi.decodeString,
      ),
      product: pulumi.decodeOptionalObjectInput(
        map['product'],
        DomainDevicesHostdevSubsysUsbSourceProduct.fromMap,
      ),
      startUpPolicy: pulumi.decodeOptionalInput(
        map['startUpPolicy'],
        pulumi.decodeString,
      ),
      vendor: pulumi.decodeOptionalObjectInput(
        map['vendor'],
        DomainDevicesHostdevSubsysUsbSourceVendor.fromMap,
      ),
    );
  }
}
