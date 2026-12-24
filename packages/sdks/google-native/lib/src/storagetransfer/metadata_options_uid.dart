import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how each file's POSIX user ID (UID) attribute should be handled by the transfer. By default, UID is not preserved. Only applicable to transfers involving POSIX file systems, and ignored for other transfers.
enum MetadataOptionsUid(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  uidUnspecified("UID_UNSPECIFIED"),
  uidSkip("UID_SKIP"),
  uidNumber("UID_NUMBER");

  static MetadataOptionsUid fromValue(String value) => switch (value) {
    "UID_UNSPECIFIED" => .uidUnspecified,
    "UID_SKIP" => .uidSkip,
    "UID_NUMBER" => .uidNumber,
    _ => throw ArgumentError('Unknown MetadataOptionsUid value: $value'),
  };
}
