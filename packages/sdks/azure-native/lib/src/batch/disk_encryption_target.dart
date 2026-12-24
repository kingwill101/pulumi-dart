import 'package:pulumi/pulumi.dart' as pulumi;

/// If omitted, no disks on the compute nodes in the pool will be encrypted.
enum DiskEncryptionTarget(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  osDisk("OsDisk"),
  temporaryDisk("TemporaryDisk");

  static DiskEncryptionTarget fromValue(String value) => switch (value) {
    "OsDisk" => .osDisk,
    "TemporaryDisk" => .temporaryDisk,
    _ => throw ArgumentError('Unknown DiskEncryptionTarget value: $value'),
  };
}
