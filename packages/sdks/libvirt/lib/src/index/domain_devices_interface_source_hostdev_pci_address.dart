// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_hostdev_pci_address_zpci.dart';

class const DomainDevicesInterfaceSourceHostdevPciAddress({
  /// Sets the bus number for the PCI device's address.
  final pulumi.Input<double?>? bus,

  /// Specifies the domain number for the PCI device's address.
  final pulumi.Input<double?>? domain,

  /// Defines the function number of the PCI device's address.
  final pulumi.Input<double?>? function,

  /// Indicates whether multi-function capability is enabled for the PCI device.
  final pulumi.Input<String?>? multiFunction,

  /// Specifies the slot number in the PCI bus for the device.
  final pulumi.Input<double?>? slot,

  /// Configures the settings specific to zPCI addressing for the PCI device.
  final pulumi.Input<DomainDevicesInterfaceSourceHostdevPciAddressZpci?>? zpci,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bus': ?bus,
      'domain': ?domain,
      'function': ?function,
      'multiFunction': ?multiFunction,
      'slot': ?slot,
      'zpci':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceHostdevPciAddressZpci,
            Map<String, dynamic>
          >(zpci, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeNumber),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeNumber),
      function: pulumi.decodeOptionalInput(
        map['function'],
        pulumi.decodeNumber,
      ),
      multiFunction: pulumi.decodeOptionalInput(
        map['multiFunction'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeOptionalInput(map['slot'], pulumi.decodeNumber),
      zpci: pulumi.decodeOptionalObjectInput(
        map['zpci'],
        DomainDevicesInterfaceSourceHostdevPciAddressZpci.fromMap,
      ),
    );
  }
}
