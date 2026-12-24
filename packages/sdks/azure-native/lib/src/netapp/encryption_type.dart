import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption type of the capacity pool, set encryption type for data at rest for this pool and all volumes in it. This value can only be set when creating new pool.
enum EncryptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSingle("Single"),
  valueDouble("Double");

  static EncryptionType fromValue(String value) => switch (value) {
    "Single" => .valueSingle,
    "Double" => .valueDouble,
    _ => throw ArgumentError('Unknown EncryptionType value: $value'),
  };
}
