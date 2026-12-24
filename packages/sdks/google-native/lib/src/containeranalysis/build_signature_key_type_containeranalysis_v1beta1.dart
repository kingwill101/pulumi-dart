import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the key, either stored in `public_key` or referenced in `key_id`.
enum BuildSignatureKeyTypeContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  keyTypeUnspecified("KEY_TYPE_UNSPECIFIED"),
  pgpAsciiArmored("PGP_ASCII_ARMORED"),
  pkixPem("PKIX_PEM");

  static BuildSignatureKeyTypeContaineranalysisV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "KEY_TYPE_UNSPECIFIED" => .keyTypeUnspecified,
    "PGP_ASCII_ARMORED" => .pgpAsciiArmored,
    "PKIX_PEM" => .pkixPem,
    _ => throw ArgumentError(
      'Unknown BuildSignatureKeyTypeContaineranalysisV1beta1 value: $value',
    ),
  };
}
