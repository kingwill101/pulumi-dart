// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_pci_source_address.dart';

class const DomainDevicesHostdevSubsysPciSource({
  /// Defines the address settings for the PCI device source.
  final pulumi.Input<DomainDevicesHostdevSubsysPciSourceAddress?>? address,

  /// Controls whether write filtering is enabled for the PCI device source.
  final pulumi.Input<String?>? writeFiltering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysPciSourceAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'writeFiltering': ?writeFiltering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesHostdevSubsysPciSourceAddress.fromMap,
      ),
      writeFiltering: pulumi.decodeOptionalInput(
        map['writeFiltering'],
        pulumi.decodeString,
      ),
    );
  }
}
