// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hub_acpi.dart';
import 'domain_devices_hub_alias.dart';

class const DomainDevicesHub({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesHubAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesHubAlias?>? alias,

  /// Indicates the type of hub device being configured.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHubAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHubAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesHubAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesHubAlias.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
