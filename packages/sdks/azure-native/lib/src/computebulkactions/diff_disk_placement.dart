import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the ephemeral disk placement for operating system disk. Possible values are: CacheDisk, ResourceDisk, NvmeDisk. The defaulting behavior is: CacheDisk if one is configured for the VM size otherwise ResourceDisk or NvmeDisk is used. Minimum api-version for NvmeDisk: 2024-03-01.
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
