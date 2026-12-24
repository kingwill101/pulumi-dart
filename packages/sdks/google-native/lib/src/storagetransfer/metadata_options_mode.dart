import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how each file's mode attribute should be handled by the transfer. By default, mode is not preserved. Only applicable to transfers involving POSIX file systems, and ignored for other transfers.
enum MetadataOptionsMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  modeSkip("MODE_SKIP"),
  modePreserve("MODE_PRESERVE");

  static MetadataOptionsMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "MODE_SKIP" => .modeSkip,
    "MODE_PRESERVE" => .modePreserve,
    _ => throw ArgumentError('Unknown MetadataOptionsMode value: $value'),
  };
}
