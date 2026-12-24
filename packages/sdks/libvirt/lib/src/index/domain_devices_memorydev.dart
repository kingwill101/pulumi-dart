// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_memorydev_acpi.dart';
import 'domain_devices_memorydev_alias.dart';
import 'domain_devices_memorydev_driver.dart';
import 'domain_devices_memorydev_source.dart';
import 'domain_devices_memorydev_target.dart';

class const DomainDevicesMemorydev({
  /// Sets the access mode for the memory device, controlling how the memory can be utilized.
  final pulumi.Input<String?>? access,

  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesMemorydevAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesMemorydevAlias?>? alias,

  /// Configures the discard attribute for the memory device, indicating whether memory should be freed.
  final pulumi.Input<String?>? discard,
  final pulumi.Input<DomainDevicesMemorydevDriver?>? driver,

  /// Sets the model for the memory device, determining its type and capabilities.
  required final pulumi.Input<String> model,

  /// Defines the source configuration for the memory device, indicating the memory backing.
  final pulumi.Input<DomainDevicesMemorydevSource?>? source,

  /// Configures the target settings for the memory device, defining how it connects to the guest.
  final pulumi.Input<DomainDevicesMemorydevTarget?>? target,

  /// Sets the universally unique identifier for the memory device.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': ?access,
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemorydevAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemorydevAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'discard': ?discard,
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemorydevDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'model': model,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemorydevSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemorydevTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeOptionalInput(map['access'], pulumi.decodeString),
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesMemorydevAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesMemorydevAlias.fromMap,
      ),
      discard: pulumi.decodeOptionalInput(map['discard'], pulumi.decodeString),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesMemorydevDriver.fromMap,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesMemorydevSource.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DomainDevicesMemorydevTarget.fromMap,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
