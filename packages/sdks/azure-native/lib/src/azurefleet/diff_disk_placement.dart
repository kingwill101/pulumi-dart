import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the ephemeral disk placement for operating system disk. Possible
/// values are: **CacheDisk,** **ResourceDisk.** The defaulting behavior is:
/// **CacheDisk** if one is configured for the VM size otherwise **ResourceDisk**
/// is used. Refer to the VM size documentation for Windows VM at
/// https://learn.microsoft.com/azure/virtual-machines/windows/sizes and Linux VM at
/// https://learn.microsoft.com/azure/virtual-machines/linux/sizes to check which VM
/// sizes exposes a cache disk.
enum DiffDiskPlacement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cacheDisk("CacheDisk"),
  resourceDisk("ResourceDisk"),
  nvmeDisk("NvmeDisk");

  static DiffDiskPlacement fromValue(String value) => switch (value) {
    "CacheDisk" => .cacheDisk,
    "ResourceDisk" => .resourceDisk,
    "NvmeDisk" => .nvmeDisk,
    _ => throw ArgumentError('Unknown DiffDiskPlacement value: $value'),
  };
}
