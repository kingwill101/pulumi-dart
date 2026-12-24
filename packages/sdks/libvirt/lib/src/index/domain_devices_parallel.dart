// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_parallel_acpi.dart';
import 'domain_devices_parallel_alias.dart';
import 'domain_devices_parallel_log.dart';
import 'domain_devices_parallel_protocol.dart';
import 'domain_devices_parallel_source.dart';
import 'domain_devices_parallel_target.dart';

class const DomainDevicesParallel({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesParallelAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesParallelAlias?>? alias,

  /// Specifies the logging options for the channel configuration.
  final pulumi.Input<DomainDevicesParallelLog?>? log,

  /// Sets the protocol type for the EGD backend.
  final pulumi.Input<DomainDevicesParallelProtocol?>? protocol,

  /// Defines the source settings for the EGD backend.
  final pulumi.Input<DomainDevicesParallelSource?>? source,

  /// Defines the target configuration for the parallel device settings within the domain.
  final pulumi.Input<DomainDevicesParallelTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'log':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelLog,
            Map<String, dynamic>
          >(log, (value) => value.toMap()),
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelProtocol,
            Map<String, dynamic>
          >(protocol, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesParallelAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesParallelAlias.fromMap,
      ),
      log: pulumi.decodeOptionalObjectInput(
        map['log'],
        DomainDevicesParallelLog.fromMap,
      ),
      protocol: pulumi.decodeOptionalObjectInput(
        map['protocol'],
        DomainDevicesParallelProtocol.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesParallelSource.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DomainDevicesParallelTarget.fromMap,
      ),
    );
  }
}
