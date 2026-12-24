import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The key algorithm to use when generating the private key.
enum CertificateIssuanceConfigKeyAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keyAlgorithmUnspecified("KEY_ALGORITHM_UNSPECIFIED"),
  rsa2048("RSA_2048"),
  ecdsaP256("ECDSA_P256");

  static CertificateIssuanceConfigKeyAlgorithm fromValue(String value) =>
      switch (value) {
        "KEY_ALGORITHM_UNSPECIFIED" => .keyAlgorithmUnspecified,
        "RSA_2048" => .rsa2048,
        "ECDSA_P256" => .ecdsaP256,
        _ => throw ArgumentError(
          'Unknown CertificateIssuanceConfigKeyAlgorithm value: $value',
        ),
      };
}
