import 'package:pulumi/pulumi.dart' as pulumi;

/// The key type.
enum KeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valuePrimary("Primary"),
  valueSecondary("Secondary");

  static KeyType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Primary" => .valuePrimary,
    "Secondary" => .valueSecondary,
    _ => throw ArgumentError('Unknown KeyType value: $value'),
  };
}
