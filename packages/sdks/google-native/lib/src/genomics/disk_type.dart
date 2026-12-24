import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the disk to create.
enum DiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  persistentHdd("PERSISTENT_HDD"),
  persistentSsd("PERSISTENT_SSD"),
  localSsd("LOCAL_SSD");

  static DiskType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "PERSISTENT_HDD" => .persistentHdd,
    "PERSISTENT_SSD" => .persistentSsd,
    "LOCAL_SSD" => .localSsd,
    _ => throw ArgumentError('Unknown DiskType value: $value'),
  };
}
