import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies which action to take on instance update with this disk. Default is to use the existing disk.
enum AttachedDiskInitializeParamsOnUpdateActionComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  recreateDisk("RECREATE_DISK"),
  recreateDiskIfSourceChanged("RECREATE_DISK_IF_SOURCE_CHANGED"),
  useExistingDisk("USE_EXISTING_DISK");

  static AttachedDiskInitializeParamsOnUpdateActionComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "RECREATE_DISK" => .recreateDisk,
    "RECREATE_DISK_IF_SOURCE_CHANGED" => .recreateDiskIfSourceChanged,
    "USE_EXISTING_DISK" => .useExistingDisk,
    _ => throw ArgumentError(
      'Unknown AttachedDiskInitializeParamsOnUpdateActionComputeBeta value: $value',
    ),
  };
}
