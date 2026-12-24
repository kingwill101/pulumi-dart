// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_point_source_vmdata_disk_response.dart';
import 'restore_point_source_vmosdisk_response.dart';

/// Describes the storage profile.
class const RestorePointSourceVMStorageProfileResponse({
  /// Gets the data disks of the VM captured at the time of the restore point creation.
  final pulumi.Input<List<RestorePointSourceVMDataDiskResponse>?>? dataDisks,

  /// Gets the disk controller type of the VM captured at the time of the restore point creation.
  required final pulumi.Input<String> diskControllerType,

  /// Gets the OS disk of the VM captured at the time of the restore point creation.
  final pulumi.Input<RestorePointSourceVMOSDiskResponse?>? osDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<RestorePointSourceVMDataDiskResponse>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  RestorePointSourceVMDataDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskControllerType': diskControllerType,
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointSourceVMOSDiskResponse,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          RestorePointSourceVMDataDiskResponse.fromMap,
        ),
      ),
      diskControllerType: pulumi.decodeInput(
        map['diskControllerType'],
        pulumi.decodeString,
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        RestorePointSourceVMOSDiskResponse.fromMap,
      ),
    );
  }
}
