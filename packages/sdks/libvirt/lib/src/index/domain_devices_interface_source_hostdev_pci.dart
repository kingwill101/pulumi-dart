// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_hostdev_pci_address.dart';

class const DomainDevicesInterfaceSourceHostdevPci({
  /// Defines the address settings for the PCI device source.
  final pulumi.Input<DomainDevicesInterfaceSourceHostdevPciAddress?>? address,

  /// Controls whether write filtering is enabled for the PCI device source.
  final pulumi.Input<String?>? writeFiltering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceHostdevPciAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'writeFiltering': ?writeFiltering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesInterfaceSourceHostdevPciAddress.fromMap,
      ),
      writeFiltering: pulumi.decodeOptionalInput(
        map['writeFiltering'],
        pulumi.decodeString,
      ),
    );
  }
}
