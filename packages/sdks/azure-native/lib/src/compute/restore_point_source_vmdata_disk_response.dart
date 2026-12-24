// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_restore_point_attributes_response.dart';
import 'managed_disk_parameters_response.dart';

/// Describes a data disk.
class const RestorePointSourceVMDataDiskResponse({
  /// Gets the caching type.
  required final pulumi.Input<String> caching,

  /// Contains Disk Restore Point properties.
  final pulumi.Input<DiskRestorePointAttributesResponse?>? diskRestorePoint,

  /// Gets the initial disk size in GB for blank data disks, and the new desired size for existing OS and Data disks.
  required final pulumi.Input<int> diskSizeGB,

  /// Gets the logical unit number.
  required final pulumi.Input<int> lun,

  /// Contains the managed disk details.
  final pulumi.Input<ManagedDiskParametersResponse?>? managedDisk,

  /// Gets the disk name.
  required final pulumi.Input<String> name,

  /// Shows true if the disk is write-accelerator enabled.
  required final pulumi.Input<bool> writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': caching,
      'diskRestorePoint':
          ?pulumi.Input.mapOptionalInputValue<
            DiskRestorePointAttributesResponse,
            Map<String, dynamic>
          >(diskRestorePoint, (value) => value.toMap()),
      'diskSizeGB': diskSizeGB,
      'lun': lun,
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskParametersResponse,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'name': name,
      'writeAcceleratorEnabled': writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      diskRestorePoint: pulumi.decodeOptionalObjectInput(
        map['diskRestorePoint'],
        DiskRestorePointAttributesResponse.fromMap,
      ),
      diskSizeGB: pulumi.decodeInput(map['diskSizeGB'], pulumi.decodeInt),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskParametersResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      writeAcceleratorEnabled: pulumi.decodeInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
