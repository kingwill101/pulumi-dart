import 'package:pulumi/pulumi.dart' as pulumi;

/// The Key to be used to generate token for user.
enum KeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrimary("primary"),
  valueSecondary("secondary");

  static KeyType fromValue(String value) => switch (value) {
    "primary" => .valuePrimary,
    "secondary" => .valueSecondary,
    _ => throw ArgumentError('Unknown KeyType value: $value'),
  };
}
