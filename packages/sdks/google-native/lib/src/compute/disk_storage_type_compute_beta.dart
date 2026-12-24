import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] Storage type of the persistent disk.
enum DiskStorageTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hdd("HDD"),
  ssd("SSD");

  static DiskStorageTypeComputeBeta fromValue(String value) => switch (value) {
    "HDD" => .hdd,
    "SSD" => .ssd,
    _ => throw ArgumentError(
      'Unknown DiskStorageTypeComputeBeta value: $value',
    ),
  };
}
