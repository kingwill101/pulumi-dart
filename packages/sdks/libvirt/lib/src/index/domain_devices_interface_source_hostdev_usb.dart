// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_hostdev_usb_address.dart';
import 'domain_devices_interface_source_hostdev_usb_product.dart';
import 'domain_devices_interface_source_hostdev_usb_vendor.dart';

class const DomainDevicesInterfaceSourceHostdevUsb({
  /// Defines the address configuration for the USB subsystem source.
  final pulumi.Input<DomainDevicesInterfaceSourceHostdevUsbAddress?>? address,

  /// Controls whether the guest can reset the USB device.
  final pulumi.Input<String?>? guestReset,

  /// Identifies the vendor of the USB device.
  final pulumi.Input<DomainDevicesInterfaceSourceHostdevUsbProduct?>? product,

  /// Configures the startup policy for the USB subsystem device.
  final pulumi.Input<String?>? startUpPolicy,

  /// Identifies the vendor of the USB device.
  final pulumi.Input<DomainDevicesInterfaceSourceHostdevUsbVendor?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceHostdevUsbAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'guestReset': ?guestReset,
      'product':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceHostdevUsbProduct,
            Map<String, dynamic>
          >(product, (value) => value.toMap()),
      'startUpPolicy': ?startUpPolicy,
      'vendor':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceHostdevUsbVendor,
            Map<String, dynamic>
          >(vendor, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesInterfaceSourceHostdevUsbAddress.fromMap,
      ),
      guestReset: pulumi.decodeOptionalInput(
        map['guestReset'],
        pulumi.decodeString,
      ),
      product: pulumi.decodeOptionalObjectInput(
        map['product'],
        DomainDevicesInterfaceSourceHostdevUsbProduct.fromMap,
      ),
      startUpPolicy: pulumi.decodeOptionalInput(
        map['startUpPolicy'],
        pulumi.decodeString,
      ),
      vendor: pulumi.decodeOptionalObjectInput(
        map['vendor'],
        DomainDevicesInterfaceSourceHostdevUsbVendor.fromMap,
      ),
    );
  }
}
