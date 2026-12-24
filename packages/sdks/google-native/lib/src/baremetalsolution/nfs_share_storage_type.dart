import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The storage type of the underlying volume.
enum NfsShareStorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  storageTypeUnspecified("STORAGE_TYPE_UNSPECIFIED"),
  ssd("SSD"),
  hdd("HDD");

  static NfsShareStorageType fromValue(String value) => switch (value) {
    "STORAGE_TYPE_UNSPECIFIED" => .storageTypeUnspecified,
    "SSD" => .ssd,
    "HDD" => .hdd,
    _ => throw ArgumentError('Unknown NfsShareStorageType value: $value'),
  };
}
