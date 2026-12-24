// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diff_disk_settings_response.dart';
import 'disk_encryption_settings_response.dart';
import 'managed_disk_parameters_response.dart';
import 'virtual_hard_disk_response.dart';

/// Specifies information about the operating system disk used by the virtual machine. For more information about disks, see [About disks and VHDs for Azure virtual machines](https://docs.microsoft.com/azure/virtual-machines/managed-disks-overview).
class const OSDiskResponse({
  /// Specifies the caching requirements. Possible values are: **None,** **ReadOnly,** **ReadWrite.** The defaulting behavior is: **None for Standard storage. ReadOnly for Premium storage.**
  final pulumi.Input<String?>? caching,

  /// Specifies how the virtual machine disk should be created. Possible values are **Attach:** This value is used when you are using a specialized disk to create the virtual machine. **FromImage:** This value is used when you are using an image to create the virtual machine. If you are using a platform image, you should also use the imageReference element described above. If you are using a marketplace image, you should also use the plan element previously described.
  required final pulumi.Input<String> createOption,

  /// Specifies whether OS Disk should be deleted or detached upon VM deletion. Possible values are: **Delete.** If this value is used, the OS disk is deleted when VM is deleted. **Detach.** If this value is used, the os disk is retained after VM is deleted. The default value is set to **Detach**. For an ephemeral OS Disk, the default value is set to **Delete**. The user cannot change the delete option for an ephemeral OS Disk.
  final pulumi.Input<String?>? deleteOption,

  /// Specifies the ephemeral Disk Settings for the operating system disk used by the virtual machine.
  final pulumi.Input<DiffDiskSettingsResponse?>? diffDiskSettings,

  /// Specifies the size of an empty data disk in gigabytes. This element can be used to overwrite the size of the disk in a virtual machine image. The property 'diskSizeGB' is the number of bytes x 1024^3 for the disk and the value cannot be larger than 1023.
  final pulumi.Input<int?>? diskSizeGB,

  /// Specifies the encryption settings for the OS Disk. Minimum api-version: 2015-06-15.
  final pulumi.Input<DiskEncryptionSettingsResponse?>? encryptionSettings,

  /// The source user image virtual hard disk. The virtual hard disk will be copied before being attached to the virtual machine. If SourceImage is provided, the destination virtual hard drive must not exist.
  final pulumi.Input<VirtualHardDiskResponse?>? image,

  /// The managed disk parameters.
  final pulumi.Input<ManagedDiskParametersResponse?>? managedDisk,

  /// The disk name.
  final pulumi.Input<String?>? name,

  /// This property allows you to specify the type of the OS that is included in the disk if creating a VM from user-image or a specialized VHD. Possible values are: **Windows,** **Linux.**
  final pulumi.Input<String?>? osType,

  /// The virtual hard disk.
  final pulumi.Input<VirtualHardDiskResponse?>? vhd,

  /// Specifies whether writeAccelerator should be enabled or disabled on the disk.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?caching,
      'createOption': createOption,
      'deleteOption': ?deleteOption,
      'diffDiskSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DiffDiskSettingsResponse,
            Map<String, dynamic>
          >(diffDiskSettings, (value) => value.toMap()),
      'diskSizeGB': ?diskSizeGB,
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionSettingsResponse,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDiskResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskParametersResponse,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'name': ?name,
      'osType': ?osType,
      'vhd':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDiskResponse,
            Map<String, dynamic>
          >(vhd, (value) => value.toMap()),
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      createOption: pulumi.decodeInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        pulumi.decodeString,
      ),
      diffDiskSettings: pulumi.decodeOptionalObjectInput(
        map['diffDiskSettings'],
        DiffDiskSettingsResponse.fromMap,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        DiskEncryptionSettingsResponse.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        VirtualHardDiskResponse.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskParametersResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      vhd: pulumi.decodeOptionalObjectInput(
        map['vhd'],
        VirtualHardDiskResponse.fromMap,
      ),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
