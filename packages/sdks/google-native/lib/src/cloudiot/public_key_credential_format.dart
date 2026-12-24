import 'package:pulumi/pulumi.dart' as pulumi;

/// The format of the key.
enum PublicKeyCredentialFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecifiedPublicKeyFormat("UNSPECIFIED_PUBLIC_KEY_FORMAT"),
  rsaPem("RSA_PEM"),
  rsaX509Pem("RSA_X509_PEM"),
  es256Pem("ES256_PEM"),
  es256X509Pem("ES256_X509_PEM");

  static PublicKeyCredentialFormat fromValue(String value) => switch (value) {
    "UNSPECIFIED_PUBLIC_KEY_FORMAT" => .unspecifiedPublicKeyFormat,
    "RSA_PEM" => .rsaPem,
    "RSA_X509_PEM" => .rsaX509Pem,
    "ES256_PEM" => .es256Pem,
    "ES256_X509_PEM" => .es256X509Pem,
    _ => throw ArgumentError('Unknown PublicKeyCredentialFormat value: $value'),
  };
}
