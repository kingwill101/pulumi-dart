// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_tpm_acpi.dart';
import 'domain_devices_tpm_alias.dart';
import 'domain_devices_tpm_backend.dart';

class const DomainDevicesTpm({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesTpmAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesTpmAlias?>? alias,

  /// Configures the backend settings for the TPM device, determining its operation mode.
  final pulumi.Input<DomainDevicesTpmBackend?>? backend,

  /// Defines the model of the TPM device to be used by the domain.
  final pulumi.Input<String?>? model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'backend':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackend,
            Map<String, dynamic>
          >(backend, (value) => value.toMap()),
      'model': ?model,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesTpmAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesTpmAlias.fromMap,
      ),
      backend: pulumi.decodeOptionalObjectInput(
        map['backend'],
        DomainDevicesTpmBackend.fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
    );
  }
}
