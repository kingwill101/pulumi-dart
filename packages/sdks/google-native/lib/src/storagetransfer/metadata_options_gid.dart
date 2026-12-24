import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how each file's POSIX group ID (GID) attribute should be handled by the transfer. By default, GID is not preserved. Only applicable to transfers involving POSIX file systems, and ignored for other transfers.
enum MetadataOptionsGid(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gidUnspecified("GID_UNSPECIFIED"),
  gidSkip("GID_SKIP"),
  gidNumber("GID_NUMBER");

  static MetadataOptionsGid fromValue(String value) => switch (value) {
    "GID_UNSPECIFIED" => .gidUnspecified,
    "GID_SKIP" => .gidSkip,
    "GID_NUMBER" => .gidNumber,
    _ => throw ArgumentError('Unknown MetadataOptionsGid value: $value'),
  };
}
