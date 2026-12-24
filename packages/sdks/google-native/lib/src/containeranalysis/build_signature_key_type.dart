import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the key, either stored in `public_key` or referenced in `key_id`
enum BuildSignatureKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keyTypeUnspecified("KEY_TYPE_UNSPECIFIED"),
  pgpAsciiArmored("PGP_ASCII_ARMORED"),
  pkixPem("PKIX_PEM");

  static BuildSignatureKeyType fromValue(String value) => switch (value) {
    "KEY_TYPE_UNSPECIFIED" => .keyTypeUnspecified,
    "PGP_ASCII_ARMORED" => .pgpAsciiArmored,
    "PKIX_PEM" => .pkixPem,
    _ => throw ArgumentError('Unknown BuildSignatureKeyType value: $value'),
  };
}
