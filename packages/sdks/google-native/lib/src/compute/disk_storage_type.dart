import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] Storage type of the persistent disk.
enum DiskStorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hdd("HDD"),
  ssd("SSD");

  static DiskStorageType fromValue(String value) => switch (value) {
    "HDD" => .hdd,
    "SSD" => .ssd,
    _ => throw ArgumentError('Unknown DiskStorageType value: $value'),
  };
}
