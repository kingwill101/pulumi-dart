// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_console_acpi.dart';
import 'domain_devices_console_alias.dart';
import 'domain_devices_console_log.dart';
import 'domain_devices_console_protocol.dart';
import 'domain_devices_console_source.dart';
import 'domain_devices_console_target.dart';

class const DomainDevicesConsole({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesConsoleAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesConsoleAlias?>? alias,

  /// Specifies the logging options for the channel configuration.
  final pulumi.Input<DomainDevicesConsoleLog?>? log,

  /// Sets the protocol type for the EGD backend.
  final pulumi.Input<DomainDevicesConsoleProtocol?>? protocol,

  /// Defines the source settings for the EGD backend.
  final pulumi.Input<DomainDevicesConsoleSource?>? source,

  /// Defines the target configuration for the console output.
  final pulumi.Input<DomainDevicesConsoleTarget?>? target,

  /// Defines the TTY settings for the console configuration.
  final pulumi.Input<String?>? tty,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesConsoleAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesConsoleAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'log':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesConsoleLog,
            Map<String, dynamic>
          >(log, (value) => value.toMap()),
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesConsoleProtocol,
            Map<String, dynamic>
          >(protocol, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesConsoleSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesConsoleTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'tty': ?tty,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesConsoleAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesConsoleAlias.fromMap,
      ),
      log: pulumi.decodeOptionalObjectInput(
        map['log'],
        DomainDevicesConsoleLog.fromMap,
      ),
      protocol: pulumi.decodeOptionalObjectInput(
        map['protocol'],
        DomainDevicesConsoleProtocol.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesConsoleSource.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DomainDevicesConsoleTarget.fromMap,
      ),
      tty: pulumi.decodeOptionalInput(map['tty'], pulumi.decodeString),
    );
  }
}
