// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_mem_balloon_acpi.dart';
import 'domain_devices_mem_balloon_alias.dart';
import 'domain_devices_mem_balloon_driver.dart';
import 'domain_devices_mem_balloon_stats.dart';

class const DomainDevicesMemBalloon({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesMemBalloonAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesMemBalloonAlias?>? alias,

  /// Configures automatic deflation of the memory balloon device when memory is freed.
  final pulumi.Input<String?>? autoDeflate,

  /// Specifies the driver configuration used for the memory balloon device, determining its operational parameters.
  final pulumi.Input<DomainDevicesMemBalloonDriver?>? driver,

  /// Enables reporting of free pages by the memory balloon device, assisting with memory management.
  final pulumi.Input<String?>? freePageReporting,

  /// Sets the model for the memory balloon device, determining its specific implementation details.
  required final pulumi.Input<String> model,

  /// Configures statistics collection for the memory balloon device, enabling performance monitoring.
  final pulumi.Input<DomainDevicesMemBalloonStats?>? stats,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemBalloonAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemBalloonAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'autoDeflate': ?autoDeflate,
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemBalloonDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'freePageReporting': ?freePageReporting,
      'model': model,
      'stats':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemBalloonStats,
            Map<String, dynamic>
          >(stats, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesMemBalloonAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesMemBalloonAlias.fromMap,
      ),
      autoDeflate: pulumi.decodeOptionalInput(
        map['autoDeflate'],
        pulumi.decodeString,
      ),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesMemBalloonDriver.fromMap,
      ),
      freePageReporting: pulumi.decodeOptionalInput(
        map['freePageReporting'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      stats: pulumi.decodeOptionalObjectInput(
        map['stats'],
        DomainDevicesMemBalloonStats.fromMap,
      ),
    );
  }
}
