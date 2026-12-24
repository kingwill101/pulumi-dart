import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Input only. Disk encryption method used on the boot and data disks, defaults to GMEK.
enum BootDiskDiskEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  diskEncryptionUnspecified("DISK_ENCRYPTION_UNSPECIFIED"),
  gmek("GMEK"),
  cmek("CMEK");

  static BootDiskDiskEncryption fromValue(String value) => switch (value) {
    "DISK_ENCRYPTION_UNSPECIFIED" => .diskEncryptionUnspecified,
    "GMEK" => .gmek,
    "CMEK" => .cmek,
    _ => throw ArgumentError('Unknown BootDiskDiskEncryption value: $value'),
  };
}
