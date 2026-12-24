// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_filesystem_source_bind.dart';
import 'domain_devices_filesystem_source_block.dart';
import 'domain_devices_filesystem_source_file.dart';
import 'domain_devices_filesystem_source_mount.dart';
import 'domain_devices_filesystem_source_ram.dart';
import 'domain_devices_filesystem_source_template.dart';
import 'domain_devices_filesystem_source_volume.dart';

class const DomainDevicesFilesystemSource({
  /// Configures the binding source for the filesystem.
  final pulumi.Input<DomainDevicesFilesystemSourceBind?>? bind,

  /// Specifies a block device as the source for the filesystem.
  final pulumi.Input<DomainDevicesFilesystemSourceBlock?>? block,

  /// Defines a file as the source for the filesystem.
  final pulumi.Input<DomainDevicesFilesystemSourceFile?>? file,

  /// Configures a mount point for the filesystem source.
  final pulumi.Input<DomainDevicesFilesystemSourceMount?>? mount,

  /// Configures a RAM source for the filesystem.
  final pulumi.Input<DomainDevicesFilesystemSourceRam?>? ram,

  /// Configures the template source for the filesystem.
  final pulumi.Input<DomainDevicesFilesystemSourceTemplate?>? template,

  /// Sets the volume element that specifies the source volume for the filesystem.
  final pulumi.Input<DomainDevicesFilesystemSourceVolume?>? volume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bind':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemSourceBind,
            Map<String, dynamic>
          >(bind, (value) => value.toMap()),
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemSourceBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'mount':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemSourceMount,
            Map<String, dynamic>
          >(mount, (value) => value.toMap()),
      'ram':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemSourceRam,
            Map<String, dynamic>
          >(ram, (value) => value.toMap()),
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemSourceTemplate,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'volume':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemSourceVolume,
            Map<String, dynamic>
          >(volume, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bind: pulumi.decodeOptionalObjectInput(
        map['bind'],
        DomainDevicesFilesystemSourceBind.fromMap,
      ),
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        DomainDevicesFilesystemSourceBlock.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesFilesystemSourceFile.fromMap,
      ),
      mount: pulumi.decodeOptionalObjectInput(
        map['mount'],
        DomainDevicesFilesystemSourceMount.fromMap,
      ),
      ram: pulumi.decodeOptionalObjectInput(
        map['ram'],
        DomainDevicesFilesystemSourceRam.fromMap,
      ),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        DomainDevicesFilesystemSourceTemplate.fromMap,
      ),
      volume: pulumi.decodeOptionalObjectInput(
        map['volume'],
        DomainDevicesFilesystemSourceVolume.fromMap,
      ),
    );
  }
}
