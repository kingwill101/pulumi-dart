// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'caching_types.dart';
import 'diff_disk_settings.dart';
import 'disk_encryption_settings.dart';
import 'managed_disk_parameters.dart';
import 'operating_system_types.dart';
import 'virtual_hard_disk.dart';

/// Specifies information about the operating system disk used by the virtual machine. For more information about disks, see [About disks and VHDs for Azure virtual machines](https://docs.microsoft.com/azure/virtual-machines/managed-disks-overview).
class const OSDisk({
  /// Specifies the caching requirements. Possible values are: **None,** **ReadOnly,** **ReadWrite.** The defaulting behavior is: **None for Standard storage. ReadOnly for Premium storage.**
  final pulumi.Input<CachingTypes?>? caching,

  /// Specifies how the virtual machine disk should be created. Possible values are **Attach:** This value is used when you are using a specialized disk to create the virtual machine. **FromImage:** This value is used when you are using an image to create the virtual machine. If you are using a platform image, you should also use the imageReference element described above. If you are using a marketplace image, you should also use the plan element previously described.
  required final pulumi.Input<dynamic> createOption,

  /// Specifies whether OS Disk should be deleted or detached upon VM deletion. Possible values are: **Delete.** If this value is used, the OS disk is deleted when VM is deleted. **Detach.** If this value is used, the os disk is retained after VM is deleted. The default value is set to **Detach**. For an ephemeral OS Disk, the default value is set to **Delete**. The user cannot change the delete option for an ephemeral OS Disk.
  final pulumi.Input<dynamic>? deleteOption,

  /// Specifies the ephemeral Disk Settings for the operating system disk used by the virtual machine.
  final pulumi.Input<DiffDiskSettings?>? diffDiskSettings,

  /// Specifies the size of an empty data disk in gigabytes. This element can be used to overwrite the size of the disk in a virtual machine image. The property 'diskSizeGB' is the number of bytes x 1024^3 for the disk and the value cannot be larger than 1023.
  final pulumi.Input<int?>? diskSizeGB,

  /// Specifies the encryption settings for the OS Disk. Minimum api-version: 2015-06-15.
  final pulumi.Input<DiskEncryptionSettings?>? encryptionSettings,

  /// The source user image virtual hard disk. The virtual hard disk will be copied before being attached to the virtual machine. If SourceImage is provided, the destination virtual hard drive must not exist.
  final pulumi.Input<VirtualHardDisk?>? image,

  /// The managed disk parameters.
  final pulumi.Input<ManagedDiskParameters?>? managedDisk,

  /// The disk name.
  final pulumi.Input<String?>? name,

  /// This property allows you to specify the type of the OS that is included in the disk if creating a VM from user-image or a specialized VHD. Possible values are: **Windows,** **Linux.**
  final pulumi.Input<OperatingSystemTypes?>? osType,

  /// The virtual hard disk.
  final pulumi.Input<VirtualHardDisk?>? vhd,

  /// Specifies whether writeAccelerator should be enabled or disabled on the disk.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?pulumi.Input.mapOptionalInputValue<CachingTypes, String>(
        caching,
        (value) => value.wireValue,
      ),
      'createOption': createOption,
      'deleteOption': ?deleteOption,
      'diffDiskSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DiffDiskSettings,
            Map<String, dynamic>
          >(diffDiskSettings, (value) => value.toMap()),
      'diskSizeGB': ?diskSizeGB,
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionSettings,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDisk,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskParameters,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'name': ?name,
      'osType':
          ?pulumi.Input.mapOptionalInputValue<OperatingSystemTypes, String>(
            osType,
            (value) => value.wireValue,
          ),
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
      caching: pulumi.decodeEnumOptionalInput(
        map['caching'],
        CachingTypes.fromValue,
      ),
      createOption: pulumi.decodeInput(map['createOption'], (value) => value),
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        (value) => value,
      ),
      diffDiskSettings: pulumi.decodeOptionalObjectInput(
        map['diffDiskSettings'],
        DiffDiskSettings.fromMap,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        DiskEncryptionSettings.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        VirtualHardDisk.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskParameters.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeEnumOptionalInput(
        map['osType'],
        OperatingSystemTypes.fromValue,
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
