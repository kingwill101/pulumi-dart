// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_arm_reference.dart';
import 'virtual_hard_disk_arm_reference.dart';
import 'virtual_machine_instance_properties_storage_profile_os_disk.dart';

/// StorageProfile - contains information about the disks and storage information for the virtual machine instance
class const VirtualMachineInstancePropertiesStorageProfile({
  /// adds data disks to the virtual machine instance
  final pulumi.Input<List<VirtualHardDiskArmReference>?>? dataDisks,

  /// Which Image to use for the virtual machine instance
  final pulumi.Input<ImageArmReference?>? imageReference,

  /// VHD to attach as OS disk
  final pulumi.Input<VirtualMachineInstancePropertiesStorageProfileOsDisk?>?
  osDisk,

  /// Id of the storage container that hosts the VM configuration file
  final pulumi.Input<String?>? vmConfigStoragePathId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualHardDiskArmReference>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualHardDiskArmReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageReference':
          ?pulumi.Input.mapOptionalInputValue<
            ImageArmReference,
            Map<String, dynamic>
          >(imageReference, (value) => value.toMap()),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesStorageProfileOsDisk,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
      'vmConfigStoragePathId': ?vmConfigStoragePathId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualHardDiskArmReference.fromMap),
      ),
      imageReference: pulumi.decodeOptionalObjectInput(
        map['imageReference'],
        ImageArmReference.fromMap,
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        VirtualMachineInstancePropertiesStorageProfileOsDisk.fromMap,
      ),
      vmConfigStoragePathId: pulumi.decodeOptionalInput(
        map['vmConfigStoragePathId'],
        pulumi.decodeString,
      ),
    );
  }
}
