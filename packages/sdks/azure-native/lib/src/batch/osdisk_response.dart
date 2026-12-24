// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diff_disk_settings_response.dart';
import 'managed_disk_response.dart';

/// Settings for the operating system disk of the virtual machine.
class const OSDiskResponse({
  /// The type of caching to enable for the disk.
  final pulumi.Input<String?>? caching,

  /// The initial disk size in GB when creating new OS disk.
  final pulumi.Input<int?>? diskSizeGB,

  /// Specifies the ephemeral Disk Settings for the operating system disk used by the virtual machine.
  final pulumi.Input<DiffDiskSettingsResponse?>? ephemeralOSDiskSettings,

  /// The managed disk parameters.
  final pulumi.Input<ManagedDiskResponse?>? managedDisk,

  /// Specifies whether writeAccelerator should be enabled or disabled on the disk.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?caching,
      'diskSizeGB': ?diskSizeGB,
      'ephemeralOSDiskSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DiffDiskSettingsResponse,
            Map<String, dynamic>
          >(ephemeralOSDiskSettings, (value) => value.toMap()),
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskResponse,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      ephemeralOSDiskSettings: pulumi.decodeOptionalObjectInput(
        map['ephemeralOSDiskSettings'],
        DiffDiskSettingsResponse.fromMap,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskResponse.fromMap,
      ),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
