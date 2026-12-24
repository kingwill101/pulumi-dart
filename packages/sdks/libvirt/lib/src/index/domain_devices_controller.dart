// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_controller_acpi.dart';
import 'domain_devices_controller_alias.dart';
import 'domain_devices_controller_driver.dart';
import 'domain_devices_controller_nvme.dart';
import 'domain_devices_controller_pci.dart';
import 'domain_devices_controller_usb.dart';
import 'domain_devices_controller_virt_io_serial.dart';
import 'domain_devices_controller_xen_bus.dart';

class const DomainDevicesController({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesControllerAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesControllerAlias?>? alias,

  /// Configures the driver for the controller device being used.
  final pulumi.Input<DomainDevicesControllerDriver?>? driver,

  /// Defines the index position of the controller within the devices list.
  final pulumi.Input<double?>? index,

  /// Specifies the model type for the controller device.
  final pulumi.Input<String?>? model,

  /// Configures NVMe-specific settings for the controller, if applicable.
  final pulumi.Input<DomainDevicesControllerNvme?>? nvme,

  /// Configures settings related to the PCI controller device.
  final pulumi.Input<DomainDevicesControllerPci?>? pci,

  /// Defines the type of the controller device being configured.
  required final pulumi.Input<String> type,

  /// Configures settings specific to the USB controller device.
  final pulumi.Input<DomainDevicesControllerUsb?>? usb,

  /// Configures settings related to the VirtIO serial controller device.
  final pulumi.Input<DomainDevicesControllerVirtIoSerial?>? virtIoSerial,

  /// Configures settings related to the Xen bus controller device.
  final pulumi.Input<DomainDevicesControllerXenBus?>? xenBus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'index': ?index,
      'model': ?model,
      'nvme':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerNvme,
            Map<String, dynamic>
          >(nvme, (value) => value.toMap()),
      'pci':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerPci,
            Map<String, dynamic>
          >(pci, (value) => value.toMap()),
      'type': type,
      'usb':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerUsb,
            Map<String, dynamic>
          >(usb, (value) => value.toMap()),
      'virtIoSerial':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerVirtIoSerial,
            Map<String, dynamic>
          >(virtIoSerial, (value) => value.toMap()),
      'xenBus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerXenBus,
            Map<String, dynamic>
          >(xenBus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesControllerAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesControllerAlias.fromMap,
      ),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesControllerDriver.fromMap,
      ),
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeNumber),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      nvme: pulumi.decodeOptionalObjectInput(
        map['nvme'],
        DomainDevicesControllerNvme.fromMap,
      ),
      pci: pulumi.decodeOptionalObjectInput(
        map['pci'],
        DomainDevicesControllerPci.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      usb: pulumi.decodeOptionalObjectInput(
        map['usb'],
        DomainDevicesControllerUsb.fromMap,
      ),
      virtIoSerial: pulumi.decodeOptionalObjectInput(
        map['virtIoSerial'],
        DomainDevicesControllerVirtIoSerial.fromMap,
      ),
      xenBus: pulumi.decodeOptionalObjectInput(
        map['xenBus'],
        DomainDevicesControllerXenBus.fromMap,
      ),
    );
  }
}
