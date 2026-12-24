import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of the disk, either SCRATCH or PERSISTENT. If not specified, the default is PERSISTENT.
enum AttachedDiskTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  persistent("PERSISTENT"),
  scratch("SCRATCH");

  static AttachedDiskTypeComputeV1 fromValue(String value) => switch (value) {
    "PERSISTENT" => .persistent,
    "SCRATCH" => .scratch,
    _ => throw ArgumentError('Unknown AttachedDiskTypeComputeV1 value: $value'),
  };
}
