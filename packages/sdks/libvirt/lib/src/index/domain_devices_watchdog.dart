// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_watchdog_acpi.dart';
import 'domain_devices_watchdog_alias.dart';

class const DomainDevicesWatchdog({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesWatchdogAcpi?>? acpi,

  /// Defines the action that the watchdog device should take when its timeout period expires, such as resetting the virtual machine or performing a graceful shutdown.
  final pulumi.Input<String?>? action,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesWatchdogAlias?>? alias,

  /// Configures the model of the watchdog device, which dictates its underlying functionality and behavior in the domain.
  required final pulumi.Input<String> model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesWatchdogAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'action': ?action,
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesWatchdogAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'model': model,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesWatchdogAcpi.fromMap,
      ),
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesWatchdogAlias.fromMap,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
    );
  }
}
