// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_vsock_acpi.dart';
import 'domain_devices_vsock_alias.dart';
import 'domain_devices_vsock_cid.dart';
import 'domain_devices_vsock_driver.dart';

class const DomainDevicesVsock({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesVsockAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesVsockAlias?>? alias,

  /// Configures the connection identifier (CID) for the vsock device.
  final pulumi.Input<DomainDevicesVsockCid?>? cid,

  /// Configures driver options for the vsock device.
  final pulumi.Input<DomainDevicesVsockDriver?>? driver,

  /// Defines the model of the vsock device for the domain.
  final pulumi.Input<String?>? model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesVsockAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesVsockAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'cid':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesVsockCid,
            Map<String, dynamic>
          >(cid, (value) => value.toMap()),
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesVsockDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'model': ?model,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesVsockAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesVsockAlias.fromMap,
      ),
      cid: pulumi.decodeOptionalObjectInput(
        map['cid'],
        DomainDevicesVsockCid.fromMap,
      ),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesVsockDriver.fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
    );
  }
}
