// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'caching_types.dart';
import 'diff_disk_settings.dart';
import 'operating_system_types.dart';
import 'virtual_hard_disk.dart';
import 'virtual_machine_scale_set_managed_disk_parameters.dart';

/// Describes a virtual machine scale set operating system disk.
class const VirtualMachineScaleSetOSDisk({
  /// Specifies the caching requirements. Possible values are: **None,** **ReadOnly,** **ReadWrite.** The default values are: **None for Standard storage. ReadOnly for Premium storage.**
  final pulumi.Input<CachingTypes?>? caching,

  /// Specifies how the virtual machines in the scale set should be created. The only allowed value is: **FromImage.** This value is used when you are using an image to create the virtual machine. If you are using a platform image, you also use the imageReference element described above. If you are using a marketplace image, you  also use the plan element previously described.
  required final pulumi.Input<dynamic> createOption,

  /// Specifies whether OS Disk should be deleted or detached upon VMSS Flex deletion (This feature is available for VMSS with Flexible OrchestrationMode only). &lt;br&gt;&lt;br&gt; Possible values: &lt;br&gt;&lt;br&gt; **Delete** If this value is used, the OS disk is deleted when VMSS Flex VM is deleted.&lt;br&gt;&lt;br&gt; **Detach** If this value is used, the OS disk is retained after VMSS Flex VM is deleted. &lt;br&gt;&lt;br&gt; The default value is set to **Delete**. For an Ephemeral OS Disk, the default value is set to **Delete**. User cannot change the delete option for Ephemeral OS Disk.
  final pulumi.Input<dynamic>? deleteOption,

  /// Specifies the ephemeral disk Settings for the operating system disk used by the virtual machine scale set.
  final pulumi.Input<DiffDiskSettings?>? diffDiskSettings,

  /// Specifies the size of an empty data disk in gigabytes. This element can be used to overwrite the size of the disk in a virtual machine image. The property 'diskSizeGB' is the number of bytes x 1024^3 for the disk and the value cannot be larger than 1023.
  final pulumi.Input<int?>? diskSizeGB,

  /// Specifies information about the unmanaged user image to base the scale set on.
  final pulumi.Input<VirtualHardDisk?>? image,

  /// The managed disk parameters.
  final pulumi.Input<VirtualMachineScaleSetManagedDiskParameters?>? managedDisk,

  /// The disk name.
  final pulumi.Input<String?>? name,

  /// This property allows you to specify the type of the OS that is included in the disk if creating a VM from user-image or a specialized VHD. Possible values are: **Windows,** **Linux.**
  final pulumi.Input<OperatingSystemTypes?>? osType,

  /// Specifies the container urls that are used to store operating system disks for the scale set.
  final pulumi.Input<List<String>?>? vhdContainers,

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
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDisk,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetManagedDiskParameters,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'name': ?name,
      'osType':
          ?pulumi.Input.mapOptionalInputValue<OperatingSystemTypes, String>(
            osType,
            (value) => value.wireValue,
          ),
      'vhdContainers': ?vhdContainers,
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
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        VirtualHardDisk.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        VirtualMachineScaleSetManagedDiskParameters.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeEnumOptionalInput(
        map['osType'],
        OperatingSystemTypes.fromValue,
      ),
      vhdContainers: pulumi.decodeOptionalInput(
        map['vhdContainers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
