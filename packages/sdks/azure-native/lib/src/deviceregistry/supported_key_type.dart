import 'package:pulumi/pulumi.dart' as pulumi;

/// Crypto type: ECC.
enum SupportedKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eCC("ECC");

  static SupportedKeyType fromValue(String value) => switch (value) {
    "ECC" => .eCC,
    _ => throw ArgumentError('Unknown SupportedKeyType value: $value'),
  };
}
