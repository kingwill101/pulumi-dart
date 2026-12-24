// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_pstore_acpi.dart';
import 'domain_devices_pstore_alias.dart';

class const DomainDevicesPstore({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesPstoreAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesPstoreAlias?>? alias,

  /// Defines the backend type of the persistent storage device, determining its underlying implementation.
  required final pulumi.Input<String> backend,

  /// Specifies the file path for where the persistent store data will be written on the host.
  required final pulumi.Input<String> path,

  /// Configures the size of the persistent storage device, determining its capacity for storing logs and states.
  required final pulumi.Input<double> size,

  /// Sets the unit of measurement for the size of the persistent storage device, indicating its size metric.
  final pulumi.Input<String?>? sizeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesPstoreAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesPstoreAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'backend': backend,
      'path': path,
      'size': size,
      'sizeUnit': ?sizeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesPstoreAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesPstoreAlias.fromMap,
      ),
      backend: pulumi.decodeInput(map['backend'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      sizeUnit: pulumi.decodeOptionalInput(
        map['sizeUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
