// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_response_data_disks.dart';
import 'virtual_machine_properties_response_image_reference.dart';
import 'virtual_machine_properties_response_os_disk.dart';

/// StorageProfile - contains information about the disks and storage information for the virtual machine
class const VirtualMachinePropertiesResponseStorageProfile({
  /// adds data disks to the virtual machine
  final pulumi.Input<List<VirtualMachinePropertiesResponseDataDisks>?>?
  dataDisks,

  /// Which Image to use for the virtual machine
  final pulumi.Input<VirtualMachinePropertiesResponseImageReference?>?
  imageReference,

  /// VHD to attach as OS disk
  final pulumi.Input<VirtualMachinePropertiesResponseOsDisk?>? osDisk,

  /// Id of the storage container that hosts the VM configuration file
  final pulumi.Input<String?>? vmConfigStoragePathId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachinePropertiesResponseDataDisks>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachinePropertiesResponseDataDisks,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageReference':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesResponseImageReference,
            Map<String, dynamic>
          >(imageReference, (value) => value.toMap()),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesResponseOsDisk,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
      'vmConfigStoragePathId': ?vmConfigStoragePathId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachinePropertiesResponseDataDisks.fromMap,
        ),
      ),
      imageReference: pulumi.decodeOptionalObjectInput(
        map['imageReference'],
        VirtualMachinePropertiesResponseImageReference.fromMap,
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        VirtualMachinePropertiesResponseOsDisk.fromMap,
      ),
      vmConfigStoragePathId: pulumi.decodeOptionalInput(
        map['vmConfigStoragePathId'],
        pulumi.decodeString,
      ),
    );
  }
}
