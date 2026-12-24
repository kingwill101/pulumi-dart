import 'package:pulumi/pulumi.dart' as pulumi;

/// This enumerates the possible sources of a volume creation.
enum VolumeCreateOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueVolumeSnapshot("VolumeSnapshot"),
  valueDiskSnapshot("DiskSnapshot"),
  valueDisk("Disk"),
  valueDiskRestorePoint("DiskRestorePoint");

  static VolumeCreateOption fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "VolumeSnapshot" => .valueVolumeSnapshot,
    "DiskSnapshot" => .valueDiskSnapshot,
    "Disk" => .valueDisk,
    "DiskRestorePoint" => .valueDiskRestorePoint,
    _ => throw ArgumentError('Unknown VolumeCreateOption value: $value'),
  };
}
