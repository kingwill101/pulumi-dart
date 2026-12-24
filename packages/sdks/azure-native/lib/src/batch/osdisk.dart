// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'caching_type.dart';
import 'diff_disk_settings.dart';
import 'managed_disk.dart';

/// Settings for the operating system disk of the virtual machine.
class const OSDisk({
  /// The type of caching to enable for the disk.
  final pulumi.Input<CachingType?>? caching,

  /// The initial disk size in GB when creating new OS disk.
  final pulumi.Input<int?>? diskSizeGB,

  /// Specifies the ephemeral Disk Settings for the operating system disk used by the virtual machine.
  final pulumi.Input<DiffDiskSettings?>? ephemeralOSDiskSettings,

  /// The managed disk parameters.
  final pulumi.Input<ManagedDisk?>? managedDisk,

  /// Specifies whether writeAccelerator should be enabled or disabled on the disk.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?pulumi.Input.mapOptionalInputValue<CachingType, String>(
        caching,
        (value) => value.wireValue,
      ),
      'diskSizeGB': ?diskSizeGB,
      'ephemeralOSDiskSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DiffDiskSettings,
            Map<String, dynamic>
          >(ephemeralOSDiskSettings, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDisk,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeEnumOptionalInput(
        map['caching'],
        CachingType.fromValue,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      ephemeralOSDiskSettings: pulumi.decodeOptionalObjectInput(
        map['ephemeralOSDiskSettings'],
        DiffDiskSettings.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDisk.fromMap,
      ),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
