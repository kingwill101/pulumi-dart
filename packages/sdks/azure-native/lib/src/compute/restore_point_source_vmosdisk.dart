// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_restore_point_attributes.dart';
import 'managed_disk_parameters.dart';

/// Describes an Operating System disk.
class const RestorePointSourceVMOSDisk({
  /// Contains Disk Restore Point properties.
  final pulumi.Input<DiskRestorePointAttributes?>? diskRestorePoint,

  /// Gets the managed disk details
  final pulumi.Input<ManagedDiskParameters?>? managedDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskRestorePoint':
          ?pulumi.Input.mapOptionalInputValue<
            DiskRestorePointAttributes,
            Map<String, dynamic>
          >(diskRestorePoint, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskParameters,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskRestorePoint: pulumi.decodeOptionalObjectInput(
        map['diskRestorePoint'],
        DiskRestorePointAttributes.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskParameters.fromMap,
      ),
    );
  }
}
