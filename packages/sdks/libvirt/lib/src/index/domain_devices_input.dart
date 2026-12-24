// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_input_acpi.dart';
import 'domain_devices_input_alias.dart';
import 'domain_devices_input_driver.dart';
import 'domain_devices_input_source.dart';

class const DomainDevicesInput({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesInputAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesInputAlias?>? alias,

  /// Indicates the bus type for the input device configuration.
  final pulumi.Input<String?>? bus,

  /// Configures the driver associated with the input device.
  final pulumi.Input<DomainDevicesInputDriver?>? driver,

  /// Specifies the model type for the input device.
  final pulumi.Input<String?>? model,

  /// Defines the source configuration for the input device.
  final pulumi.Input<DomainDevicesInputSource?>? source,

  /// Indicates the type of input device being configured.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInputAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInputAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'bus': ?bus,
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInputDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'model': ?model,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInputSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesInputAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesInputAlias.fromMap,
      ),
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeString),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesInputDriver.fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesInputSource.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
