// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_instance_managed_disk_parameters_response.dart';

/// VHD to attach as OS disk
class const VirtualMachineInstancePropertiesStorageProfileOsDiskResponse({
  /// The Azure Resource ID for a Virtual Hard Disk.
  final pulumi.Input<String?>? id,

  /// The managed disk parameters.
  final pulumi.Input<VirtualMachineInstanceManagedDiskParametersResponse?>?
  managedDisk,

  /// This property allows you to specify the type of the OS that is included in the disk if creating a VM from user-image or a specialized VHD. Possible values are: Windows, Linux.
  final pulumi.Input<String?>? osType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstanceManagedDiskParametersResponse,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'osType': ?osType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        VirtualMachineInstanceManagedDiskParametersResponse.fromMap,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
    );
  }
}
