// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_pci_driver.dart';
import 'domain_devices_hostdev_subsys_pci_source.dart';
import 'domain_devices_hostdev_subsys_pci_teaming.dart';

class const DomainDevicesHostdevSubsysPci({
  /// Sets the display attributes for the PCI subsystem device.
  final pulumi.Input<String?>? display,

  /// Defines the driver configuration for the PCI subsystem device.
  final pulumi.Input<DomainDevicesHostdevSubsysPciDriver?>? driver,

  /// Configures the use of framebuffer memory for the PCI device.
  final pulumi.Input<String?>? ramFb,

  /// Specifies the source configuration for the PCI device being passed through.
  final pulumi.Input<DomainDevicesHostdevSubsysPciSource?>? source,

  /// Configures the teaming settings for the PCI device.
  final pulumi.Input<DomainDevicesHostdevSubsysPciTeaming?>? teaming,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'display': ?display,
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysPciDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'ramFb': ?ramFb,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysPciSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'teaming':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysPciTeaming,
            Map<String, dynamic>
          >(teaming, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      display: pulumi.decodeOptionalInput(map['display'], pulumi.decodeString),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesHostdevSubsysPciDriver.fromMap,
      ),
      ramFb: pulumi.decodeOptionalInput(map['ramFb'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesHostdevSubsysPciSource.fromMap,
      ),
      teaming: pulumi.decodeOptionalObjectInput(
        map['teaming'],
        DomainDevicesHostdevSubsysPciTeaming.fromMap,
      ),
    );
  }
}
