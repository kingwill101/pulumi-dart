import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the ephemeral disk placement for operating system disk. Possible values are: **CacheDisk,** **ResourceDisk,** **NvmeDisk.** The defaulting behavior is: **CacheDisk** if one is configured for the VM size otherwise **ResourceDisk** or **NvmeDisk** is used. Refer to the VM size documentation for Windows VM at https://docs.microsoft.com/azure/virtual-machines/windows/sizes and Linux VM at https://docs.microsoft.com/azure/virtual-machines/linux/sizes to check which VM sizes exposes a cache disk. Minimum api-version for NvmeDisk: 2024-03-01.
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
