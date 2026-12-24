import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how symlinks should be handled by the transfer. By default, symlinks are not preserved. Only applicable to transfers involving POSIX file systems, and ignored for other transfers.
enum MetadataOptionsSymlink(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  symlinkUnspecified("SYMLINK_UNSPECIFIED"),
  symlinkSkip("SYMLINK_SKIP"),
  symlinkPreserve("SYMLINK_PRESERVE");

  static MetadataOptionsSymlink fromValue(String value) => switch (value) {
    "SYMLINK_UNSPECIFIED" => .symlinkUnspecified,
    "SYMLINK_SKIP" => .symlinkSkip,
    "SYMLINK_PRESERVE" => .symlinkPreserve,
    _ => throw ArgumentError('Unknown MetadataOptionsSymlink value: $value'),
  };
}
