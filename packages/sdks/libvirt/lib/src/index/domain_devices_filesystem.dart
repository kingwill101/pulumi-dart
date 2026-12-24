// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_filesystem_acpi.dart';
import 'domain_devices_filesystem_alias.dart';
import 'domain_devices_filesystem_binary.dart';
import 'domain_devices_filesystem_boot.dart';
import 'domain_devices_filesystem_driver.dart';
import 'domain_devices_filesystem_id_map.dart';
import 'domain_devices_filesystem_source.dart';
import 'domain_devices_filesystem_target.dart';

class const DomainDevicesFilesystem({
  /// Sets the access mode for filesystem devices, controlling permissions.
  final pulumi.Input<String?>? accessMode,

  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesFilesystemAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesFilesystemAlias?>? alias,

  /// Configures binary options for the filesystem device, including cache settings.
  final pulumi.Input<DomainDevicesFilesystemBinary?>? binary,

  /// Configures the boot settings for the redirected device, controlling its initialization at domain startup.
  final pulumi.Input<DomainDevicesFilesystemBoot?>? boot,

  /// Configures the directory mode for the filesystem.
  final pulumi.Input<String?>? dmode,

  /// Specifies the driver used for the filesystem.
  final pulumi.Input<DomainDevicesFilesystemDriver?>? driver,

  /// Configures the file mode for the filesystem.
  final pulumi.Input<String?>? fmode,

  /// Sets up ID mapping for the filesystem to control access permissions.
  final pulumi.Input<DomainDevicesFilesystemIdMap?>? idMap,

  /// Sets the emulated model for the filesystem.
  final pulumi.Input<String?>? model,

  /// Configures whether multiple devices can be attached to the filesystem.
  final pulumi.Input<String?>? multiDevs,

  /// Specifies if the filesystem is read-only.
  final pulumi.Input<bool?>? readOnly,

  /// Defines the source for the filesystem.
  final pulumi.Input<DomainDevicesFilesystemSource?>? source,

  /// Configures the hard limit on the space allocated for the filesystem.
  final pulumi.Input<double?>? spaceHardLimit,

  /// Sets the unit of measure for the hard limit space allocation for the filesystem.
  final pulumi.Input<String?>? spaceHardLimitUnit,

  /// Configures the soft limit on the space allocated for the filesystem.
  final pulumi.Input<double?>? spaceSoftLimit,

  /// Sets the unit of measure for the soft limit space allocation for the filesystem.
  final pulumi.Input<String?>? spaceSoftLimitUnit,

  /// Specifies the target element defining where the filesystem is mounted in the guest.
  final pulumi.Input<DomainDevicesFilesystemTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'binary':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemBinary,
            Map<String, dynamic>
          >(binary, (value) => value.toMap()),
      'boot':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemBoot,
            Map<String, dynamic>
          >(boot, (value) => value.toMap()),
      'dmode': ?dmode,
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'fmode': ?fmode,
      'idMap':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemIdMap,
            Map<String, dynamic>
          >(idMap, (value) => value.toMap()),
      'model': ?model,
      'multiDevs': ?multiDevs,
      'readOnly': ?readOnly,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'spaceHardLimit': ?spaceHardLimit,
      'spaceHardLimitUnit': ?spaceHardLimitUnit,
      'spaceSoftLimit': ?spaceSoftLimit,
      'spaceSoftLimitUnit': ?spaceSoftLimitUnit,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptionalInput(
        map['accessMode'],
        pulumi.decodeString,
      ),
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesFilesystemAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesFilesystemAlias.fromMap,
      ),
      binary: pulumi.decodeOptionalObjectInput(
        map['binary'],
        DomainDevicesFilesystemBinary.fromMap,
      ),
      boot: pulumi.decodeOptionalObjectInput(
        map['boot'],
        DomainDevicesFilesystemBoot.fromMap,
      ),
      dmode: pulumi.decodeOptionalInput(map['dmode'], pulumi.decodeString),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesFilesystemDriver.fromMap,
      ),
      fmode: pulumi.decodeOptionalInput(map['fmode'], pulumi.decodeString),
      idMap: pulumi.decodeOptionalObjectInput(
        map['idMap'],
        DomainDevicesFilesystemIdMap.fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      multiDevs: pulumi.decodeOptionalInput(
        map['multiDevs'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesFilesystemSource.fromMap,
      ),
      spaceHardLimit: pulumi.decodeOptionalInput(
        map['spaceHardLimit'],
        pulumi.decodeNumber,
      ),
      spaceHardLimitUnit: pulumi.decodeOptionalInput(
        map['spaceHardLimitUnit'],
        pulumi.decodeString,
      ),
      spaceSoftLimit: pulumi.decodeOptionalInput(
        map['spaceSoftLimit'],
        pulumi.decodeNumber,
      ),
      spaceSoftLimitUnit: pulumi.decodeOptionalInput(
        map['spaceSoftLimitUnit'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DomainDevicesFilesystemTarget.fromMap,
      ),
    );
  }
}
