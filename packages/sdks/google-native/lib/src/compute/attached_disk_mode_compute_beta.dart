import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode in which to attach this disk, either READ_WRITE or READ_ONLY. If not specified, the default is to attach the disk in READ_WRITE mode.
enum AttachedDiskModeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  readOnly("READ_ONLY"),
  readWrite("READ_WRITE");

  static AttachedDiskModeComputeBeta fromValue(String value) => switch (value) {
    "READ_ONLY" => .readOnly,
    "READ_WRITE" => .readWrite,
    _ => throw ArgumentError(
      'Unknown AttachedDiskModeComputeBeta value: $value',
    ),
  };
}
