import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. A signature algorithm that must be used. If this is omitted, any EC-based signature algorithm will be allowed.
enum EcKeyTypeSignatureAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ecSignatureAlgorithmUnspecified("EC_SIGNATURE_ALGORITHM_UNSPECIFIED"),
  ecdsaP256("ECDSA_P256"),
  ecdsaP384("ECDSA_P384"),
  eddsa25519("EDDSA_25519");

  static EcKeyTypeSignatureAlgorithm fromValue(String value) => switch (value) {
    "EC_SIGNATURE_ALGORITHM_UNSPECIFIED" => .ecSignatureAlgorithmUnspecified,
    "ECDSA_P256" => .ecdsaP256,
    "ECDSA_P384" => .ecdsaP384,
    "EDDSA_25519" => .eddsa25519,
    _ => throw ArgumentError(
      'Unknown EcKeyTypeSignatureAlgorithm value: $value',
    ),
  };
}
