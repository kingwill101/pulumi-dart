// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference.dart';
import 'managed_disk_parameters.dart';
import 'virtual_hard_disk.dart';

/// Describes a data disk.
class const DataDisk({
  /// Specifies the caching requirements. Possible values are: None, ReadOnly, ReadWrite. The defaulting behavior is: None for Standard storage. ReadOnly for Premium storage.
  final pulumi.Input<dynamic>? caching,

  /// Specifies how the virtual machine disk should be created. Possible values are Attach, FromImage, Empty, Copy, Restore.
  required final pulumi.Input<dynamic> createOption,

  /// Specifies whether data disk should be deleted or detached upon VM deletion. Possible values are: Delete, Detach. The default value is set to Detach.
  final pulumi.Input<dynamic>? deleteOption,

  /// Specifies the detach behavior to be used while detaching a disk or which is already in the process of detachment from the virtual machine. Supported values: ForceDetach. This feature is still in preview. To force-detach a data disk update toBeDetached to 'true' along with setting detachOption: 'ForceDetach'.
  final pulumi.Input<dynamic>? detachOption,

  /// Specifies the size of an empty data disk in gigabytes. This element can be used to overwrite the size of the disk in a virtual machine image. The property 'diskSizeGB' is the number of bytes x 1024^3 for the disk and the value cannot be larger than 1023.
  final pulumi.Input<int?>? diskSizeGB,

  /// The source user image virtual hard disk. The virtual hard disk will be copied before being attached to the virtual machine. If SourceImage is provided, the destination virtual hard drive must not exist.
  final pulumi.Input<VirtualHardDisk?>? image,

  /// Specifies the logical unit number of the data disk. This value is used to identify data disks within the VM and therefore must be unique for each data disk attached to a VM.
  required final pulumi.Input<int> lun,

  /// The managed disk parameters.
  final pulumi.Input<ManagedDiskParameters?>? managedDisk,

  /// The disk name.
  final pulumi.Input<String?>? name,

  /// The source resource identifier. It can be a snapshot, or disk restore point from which to create a disk.
  final pulumi.Input<ApiEntityReference?>? sourceResource,

  /// Specifies whether the data disk is in process of detachment from the VirtualMachine/VirtualMachineScaleset.
  final pulumi.Input<bool?>? toBeDetached,

  /// The virtual hard disk.
  final pulumi.Input<VirtualHardDisk?>? vhd,

  /// Specifies whether writeAccelerator should be enabled or disabled on the disk.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?caching,
      'createOption': createOption,
      'deleteOption': ?deleteOption,
      'detachOption': ?detachOption,
      'diskSizeGB': ?diskSizeGB,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDisk,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'lun': lun,
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskParameters,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'name': ?name,
      'sourceResource':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReference,
            Map<String, dynamic>
          >(sourceResource, (value) => value.toMap()),
      'toBeDetached': ?toBeDetached,
      'vhd':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDisk,
            Map<String, dynamic>
          >(vhd, (value) => value.toMap()),
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeOptionalInput(map['caching'], (value) => value),
      createOption: pulumi.decodeInput(map['createOption'], (value) => value),
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        (value) => value,
      ),
      detachOption: pulumi.decodeOptionalInput(
        map['detachOption'],
        (value) => value,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        VirtualHardDisk.fromMap,
      ),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskParameters.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceResource: pulumi.decodeOptionalObjectInput(
        map['sourceResource'],
        ApiEntityReference.fromMap,
      ),
      toBeDetached: pulumi.decodeOptionalInput(
        map['toBeDetached'],
        pulumi.decodeBool,
      ),
      vhd: pulumi.decodeOptionalObjectInput(
        map['vhd'],
        VirtualHardDisk.fromMap,
      ),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
