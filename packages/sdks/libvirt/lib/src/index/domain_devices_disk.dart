// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_acpi.dart';
import 'domain_devices_disk_alias.dart';
import 'domain_devices_disk_auth.dart';
import 'domain_devices_disk_backend_domain.dart';
import 'domain_devices_disk_backing_store.dart';
import 'domain_devices_disk_block_io.dart';
import 'domain_devices_disk_boot.dart';
import 'domain_devices_disk_driver.dart';
import 'domain_devices_disk_encryption.dart';
import 'domain_devices_disk_geometry.dart';
import 'domain_devices_disk_io_tune.dart';
import 'domain_devices_disk_mirror.dart';
import 'domain_devices_disk_source.dart';
import 'domain_devices_disk_target.dart';
import 'domain_devices_disk_throttle_filters.dart';
import 'domain_devices_disk_transient.dart';

class const DomainDevicesDisk({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesDiskAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesDiskAlias?>? alias,

  /// Configures authentication settings for the iSCSI source.
  final pulumi.Input<DomainDevicesDiskAuth?>? auth,

  /// Specifies the backend domain associated with the interface, allowing for advanced network configurations.
  final pulumi.Input<DomainDevicesDiskBackendDomain?>? backendDomain,

  /// Specifies the backing store settings for the mirrored disk, determining its source and configuration.
  final pulumi.Input<DomainDevicesDiskBackingStore?>? backingStore,

  /// Configures block I/O settings for the disk.
  final pulumi.Input<DomainDevicesDiskBlockIo?>? blockIo,

  /// Configures the boot settings for the redirected device, controlling its initialization at domain startup.
  final pulumi.Input<DomainDevicesDiskBoot?>? boot,

  /// Specifies the device identifier for the disk.
  final pulumi.Input<String?>? device,

  /// Configures the driver settings for the disk device.
  final pulumi.Input<DomainDevicesDiskDriver?>? driver,

  /// Configures encryption settings for the disk, enhancing data security.
  final pulumi.Input<DomainDevicesDiskEncryption?>? encryption,

  /// Configures the geometry of the disk, including parameters that define its layout and structure.
  final pulumi.Input<DomainDevicesDiskGeometry?>? geometry,

  /// Provides I/O tuning settings for the disk, allowing various performance optimizations based on workload.
  final pulumi.Input<DomainDevicesDiskIoTune?>? ioTune,

  /// Configures the disk as a mirror, providing redundancy and improved data integrity through synchronization.
  final pulumi.Input<DomainDevicesDiskMirror?>? mirror,

  /// Configures the model type for the disk device in the VM.
  final pulumi.Input<String?>? model,

  /// Specifies the product name of the disk device presented to the guest.
  final pulumi.Input<String?>? product,

  /// Enables or disables raw I/O operations for the disk device.
  final pulumi.Input<String?>? rawIo,

  /// Configures the read-only state for the disk, preventing write operations.
  final pulumi.Input<bool?>? readOnly,

  /// Sets the serial number for the disk device, making it identifiable.
  final pulumi.Input<String?>? serial,

  /// Configures SGIO (SCSI Generic I/O) for the disk, affecting how I/O requests are processed.
  final pulumi.Input<String?>? sgio,

  /// Specifies whether the disk can be shared among multiple guests.
  final pulumi.Input<bool?>? shareable,

  /// Indicates whether the disk is a snapshot of another disk image.
  final pulumi.Input<String?>? snapshot,

  /// Specifies the source of the backing store, determining its origin and how it is accessed.
  final pulumi.Input<DomainDevicesDiskSource?>? source,

  /// Configures the target settings for the disk device.
  final pulumi.Input<DomainDevicesDiskTarget?>? target,

  /// Manages the throttle filters applied to the disk device for I/O regulation.
  final pulumi.Input<DomainDevicesDiskThrottleFilters?>? throttleFilters,

  /// Controls whether the disk device is defined as a transient resource.
  final pulumi.Input<DomainDevicesDiskTransient?>? transient,

  /// Specifies the vendor name associated with the disk device.
  final pulumi.Input<String?>? vendor,

  /// Configures the World Wide Name (WWN) for the disk device to uniquely identify it.
  final pulumi.Input<String?>? wwn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'backendDomain':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackendDomain,
            Map<String, dynamic>
          >(backendDomain, (value) => value.toMap()),
      'backingStore':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStore,
            Map<String, dynamic>
          >(backingStore, (value) => value.toMap()),
      'blockIo':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBlockIo,
            Map<String, dynamic>
          >(blockIo, (value) => value.toMap()),
      'boot':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBoot,
            Map<String, dynamic>
          >(boot, (value) => value.toMap()),
      'device': ?device,
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'geometry':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskGeometry,
            Map<String, dynamic>
          >(geometry, (value) => value.toMap()),
      'ioTune':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskIoTune,
            Map<String, dynamic>
          >(ioTune, (value) => value.toMap()),
      'mirror':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirror,
            Map<String, dynamic>
          >(mirror, (value) => value.toMap()),
      'model': ?model,
      'product': ?product,
      'rawIo': ?rawIo,
      'readOnly': ?readOnly,
      'serial': ?serial,
      'sgio': ?sgio,
      'shareable': ?shareable,
      'snapshot': ?snapshot,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'throttleFilters':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskThrottleFilters,
            Map<String, dynamic>
          >(throttleFilters, (value) => value.toMap()),
      'transient':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskTransient,
            Map<String, dynamic>
          >(transient, (value) => value.toMap()),
      'vendor': ?vendor,
      'wwn': ?wwn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesDiskAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesDiskAlias.fromMap,
      ),
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        DomainDevicesDiskAuth.fromMap,
      ),
      backendDomain: pulumi.decodeOptionalObjectInput(
        map['backendDomain'],
        DomainDevicesDiskBackendDomain.fromMap,
      ),
      backingStore: pulumi.decodeOptionalObjectInput(
        map['backingStore'],
        DomainDevicesDiskBackingStore.fromMap,
      ),
      blockIo: pulumi.decodeOptionalObjectInput(
        map['blockIo'],
        DomainDevicesDiskBlockIo.fromMap,
      ),
      boot: pulumi.decodeOptionalObjectInput(
        map['boot'],
        DomainDevicesDiskBoot.fromMap,
      ),
      device: pulumi.decodeOptionalInput(map['device'], pulumi.decodeString),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesDiskDriver.fromMap,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        DomainDevicesDiskEncryption.fromMap,
      ),
      geometry: pulumi.decodeOptionalObjectInput(
        map['geometry'],
        DomainDevicesDiskGeometry.fromMap,
      ),
      ioTune: pulumi.decodeOptionalObjectInput(
        map['ioTune'],
        DomainDevicesDiskIoTune.fromMap,
      ),
      mirror: pulumi.decodeOptionalObjectInput(
        map['mirror'],
        DomainDevicesDiskMirror.fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeString),
      rawIo: pulumi.decodeOptionalInput(map['rawIo'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      serial: pulumi.decodeOptionalInput(map['serial'], pulumi.decodeString),
      sgio: pulumi.decodeOptionalInput(map['sgio'], pulumi.decodeString),
      shareable: pulumi.decodeOptionalInput(
        map['shareable'],
        pulumi.decodeBool,
      ),
      snapshot: pulumi.decodeOptionalInput(
        map['snapshot'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesDiskSource.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DomainDevicesDiskTarget.fromMap,
      ),
      throttleFilters: pulumi.decodeOptionalObjectInput(
        map['throttleFilters'],
        DomainDevicesDiskThrottleFilters.fromMap,
      ),
      transient: pulumi.decodeOptionalObjectInput(
        map['transient'],
        DomainDevicesDiskTransient.fromMap,
      ),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
      wwn: pulumi.decodeOptionalInput(map['wwn'], pulumi.decodeString),
    );
  }
}
