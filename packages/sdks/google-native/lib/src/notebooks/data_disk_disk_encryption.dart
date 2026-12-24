import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Input only. Disk encryption method used on the boot and data disks, defaults to GMEK.
enum DataDiskDiskEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  diskEncryptionUnspecified("DISK_ENCRYPTION_UNSPECIFIED"),
  gmek("GMEK"),
  cmek("CMEK");

  static DataDiskDiskEncryption fromValue(String value) => switch (value) {
    "DISK_ENCRYPTION_UNSPECIFIED" => .diskEncryptionUnspecified,
    "GMEK" => .gmek,
    "CMEK" => .cmek,
    _ => throw ArgumentError('Unknown DataDiskDiskEncryption value: $value'),
  };
}
