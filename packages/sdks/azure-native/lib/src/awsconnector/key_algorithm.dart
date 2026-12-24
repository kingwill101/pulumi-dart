import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum KeyAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eCPrime256v1("EC_prime256v1"),
  eCSecp384r1("EC_secp384r1"),
  eCSecp521r1("EC_secp521r1"),
  rSA1024("RSA_1024"),
  rSA2048("RSA_2048"),
  rSA3072("RSA_3072"),
  rSA4096("RSA_4096");

  static KeyAlgorithm fromValue(String value) => switch (value) {
    "EC_prime256v1" => .eCPrime256v1,
    "EC_secp384r1" => .eCSecp384r1,
    "EC_secp521r1" => .eCSecp521r1,
    "RSA_1024" => .rSA1024,
    "RSA_2048" => .rSA2048,
    "RSA_3072" => .rSA3072,
    "RSA_4096" => .rSA4096,
    _ => throw ArgumentError('Unknown KeyAlgorithm value: $value'),
  };
}
