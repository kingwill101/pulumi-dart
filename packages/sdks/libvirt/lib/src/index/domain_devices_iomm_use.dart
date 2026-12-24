// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_iomm_use_acpi.dart';
import 'domain_devices_iomm_use_alias.dart';
import 'domain_devices_iomm_use_driver.dart';

class const DomainDevicesIommUse({
  /// Configures ACPI Error Record Serialization Table (ERST) parameters associated with the pstore device for recording crash logs.
  final pulumi.Input<DomainDevicesIommUseAcpi?>? acpi,

  /// Specifies the guest bus address at which the pstore device is attached (bus/slot/function details), if the hypervisor allows explicit placement.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Assigns an internal alias object to the pstore device, which can be used by management tooling to reference the device.
  final pulumi.Input<DomainDevicesIommUseAlias?>? alias,

  /// Configures model-specific driver options for the IOMMU, such as address width, interrupt remapping, and caching behavior.
  final pulumi.Input<DomainDevicesIommUseDriver?>? driver,

  /// Selects the IOMMU model to expose to the guest; valid values include "intel", "smmuv3", and "virtio" depending on architecture and QEMU version.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  required final pulumi.Input<String> model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesIommUseAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesIommUseAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesIommUseDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'model': model,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesIommUseAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesIommUseAlias.fromMap,
      ),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesIommUseDriver.fromMap,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
    );
  }
}
