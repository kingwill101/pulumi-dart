// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_settings_response.dart';
import 'disk_restore_point_attributes_response.dart';
import 'managed_disk_parameters_response.dart';

/// Describes an Operating System disk.
class const RestorePointSourceVMOSDiskResponse({
  /// Gets the caching type.
  required final pulumi.Input<String> caching,

  /// Contains Disk Restore Point properties.
  final pulumi.Input<DiskRestorePointAttributesResponse?>? diskRestorePoint,

  /// Gets the disk size in GB.
  required final pulumi.Input<int> diskSizeGB,

  /// Gets the disk encryption settings.
  required final pulumi.Input<DiskEncryptionSettingsResponse>
  encryptionSettings,

  /// Gets the managed disk details
  final pulumi.Input<ManagedDiskParametersResponse?>? managedDisk,

  /// Gets the disk name.
  required final pulumi.Input<String> name,

  /// Gets the Operating System type.
  required final pulumi.Input<String> osType,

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
      'encryptionSettings':
          pulumi.Input.mapInputValue<
            DiskEncryptionSettingsResponse,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskParametersResponse,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'name': name,
      'osType': osType,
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
      encryptionSettings: pulumi.decodeObjectInput(
        map['encryptionSettings'],
        DiskEncryptionSettingsResponse.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskParametersResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      writeAcceleratorEnabled: pulumi.decodeInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
