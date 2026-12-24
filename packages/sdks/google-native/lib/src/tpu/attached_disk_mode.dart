import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode in which to attach this disk. If not specified, the default is READ_WRITE mode. Only applicable to data_disks.
enum AttachedDiskMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  diskModeUnspecified("DISK_MODE_UNSPECIFIED"),
  readWrite("READ_WRITE"),
  readOnly("READ_ONLY");

  static AttachedDiskMode fromValue(String value) => switch (value) {
    "DISK_MODE_UNSPECIFIED" => .diskModeUnspecified,
    "READ_WRITE" => .readWrite,
    "READ_ONLY" => .readOnly,
    _ => throw ArgumentError('Unknown AttachedDiskMode value: $value'),
  };
}
