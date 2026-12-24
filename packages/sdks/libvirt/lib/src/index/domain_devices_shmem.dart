// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_shmem_acpi.dart';
import 'domain_devices_shmem_alias.dart';
import 'domain_devices_shmem_model.dart';
import 'domain_devices_shmem_msi.dart';
import 'domain_devices_shmem_server.dart';

class const DomainDevicesShmem({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesShmemAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesShmemAlias?>? alias,

  /// Configures the model type for the shared memory device, defining the emulated functionality.
  final pulumi.Input<DomainDevicesShmemModel?>? model,

  /// Configures MSI settings for the shared memory device, enhancing interrupt handling.
  final pulumi.Input<DomainDevicesShmemMsi?>? msi,

  /// Specifies the name attribute for the shared memory device, acting as its identifier.
  required final pulumi.Input<String> name,

  /// Sets the role for the shared memory device, defining its purpose within the configuration.
  final pulumi.Input<String?>? role,

  /// Configures server parameters for the shared memory device, enabling network-based communication.
  final pulumi.Input<DomainDevicesShmemServer?>? server,

  /// Configures the size of the shared memory device allocated for the guest.
  final pulumi.Input<double?>? size,

  /// Sets the unit of measurement for the shared memory size, such as bytes or kilobytes.
  final pulumi.Input<String?>? sizeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesShmemAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesShmemAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesShmemModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'msi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesShmemMsi,
            Map<String, dynamic>
          >(msi, (value) => value.toMap()),
      'name': name,
      'role': ?role,
      'server':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesShmemServer,
            Map<String, dynamic>
          >(server, (value) => value.toMap()),
      'size': ?size,
      'sizeUnit': ?sizeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesShmemAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesShmemAlias.fromMap,
      ),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        DomainDevicesShmemModel.fromMap,
      ),
      msi: pulumi.decodeOptionalObjectInput(
        map['msi'],
        DomainDevicesShmemMsi.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      server: pulumi.decodeOptionalObjectInput(
        map['server'],
        DomainDevicesShmemServer.fromMap,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      sizeUnit: pulumi.decodeOptionalInput(
        map['sizeUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
