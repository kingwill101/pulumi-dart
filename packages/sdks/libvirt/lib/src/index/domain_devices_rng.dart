// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_rng_acpi.dart';
import 'domain_devices_rng_alias.dart';
import 'domain_devices_rng_backend.dart';
import 'domain_devices_rng_driver.dart';
import 'domain_devices_rng_rate.dart';

class const DomainDevicesRng({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesRngAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesRngAlias?>? alias,

  /// Configures the backend settings for the random number generator device.
  final pulumi.Input<DomainDevicesRngBackend?>? backend,

  /// Specifies the driver settings for the random number generator device.
  final pulumi.Input<DomainDevicesRngDriver?>? driver,

  /// Sets the model type for the random number generator device.
  required final pulumi.Input<String> model,

  /// Configures the rate of data provided by the random number generator device.
  final pulumi.Input<DomainDevicesRngRate?>? rate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'backend':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngBackend,
            Map<String, dynamic>
          >(backend, (value) => value.toMap()),
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'model': model,
      'rate':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngRate,
            Map<String, dynamic>
          >(rate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesRngAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesRngAlias.fromMap,
      ),
      backend: pulumi.decodeOptionalObjectInput(
        map['backend'],
        DomainDevicesRngBackend.fromMap,
      ),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesRngDriver.fromMap,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      rate: pulumi.decodeOptionalObjectInput(
        map['rate'],
        DomainDevicesRngRate.fromMap,
      ),
    );
  }
}
