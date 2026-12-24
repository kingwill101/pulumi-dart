import 'package:pulumi/pulumi.dart' as pulumi;

/// The elliptic curve name. For valid values, see JsonWebKeyCurveName. Default for EC and EC-HSM keys is P-256
enum JsonWebKeyCurveName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  p256("P-256"),
  p384("P-384"),
  p521("P-521"),
  p256K("P-256K");

  static JsonWebKeyCurveName fromValue(String value) => switch (value) {
    "P-256" => .p256,
    "P-384" => .p384,
    "P-521" => .p521,
    "P-256K" => .p256K,
    _ => throw ArgumentError('Unknown JsonWebKeyCurveName value: $value'),
  };
}
