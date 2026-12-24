import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The type of storage used by this cluster to serve its parent instance's tables, unless explicitly overridden.
enum ClusterDefaultStorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  storageTypeUnspecified("STORAGE_TYPE_UNSPECIFIED"),
  ssd("SSD"),
  hdd("HDD");

  static ClusterDefaultStorageType fromValue(String value) => switch (value) {
    "STORAGE_TYPE_UNSPECIFIED" => .storageTypeUnspecified,
    "SSD" => .ssd,
    "HDD" => .hdd,
    _ => throw ArgumentError('Unknown ClusterDefaultStorageType value: $value'),
  };
}
