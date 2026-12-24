// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_point_source_vmdata_disk.dart';
import 'restore_point_source_vmosdisk.dart';

/// Describes the storage profile.
class const RestorePointSourceVMStorageProfile({
  /// Gets the data disks of the VM captured at the time of the restore point creation.
  final pulumi.Input<List<RestorePointSourceVMDataDisk>?>? dataDisks,

  /// Gets the OS disk of the VM captured at the time of the restore point creation.
  final pulumi.Input<RestorePointSourceVMOSDisk?>? osDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<RestorePointSourceVMDataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  RestorePointSourceVMDataDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointSourceVMOSDisk,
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
          RestorePointSourceVMDataDisk.fromMap,
        ),
      ),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        RestorePointSourceVMOSDisk.fromMap,
      ),
    );
  }
}
