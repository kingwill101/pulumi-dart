import 'package:pulumi/pulumi.dart' as pulumi;

/// algorithm for private key.
enum PrivateKeyAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ec256("Ec256"),
  ec384("Ec384"),
  ec521("Ec521"),
  ed25519("Ed25519"),
  rsa2048("Rsa2048"),
  rsa4096("Rsa4096"),
  rsa8192("Rsa8192");

  static PrivateKeyAlgorithm fromValue(String value) => switch (value) {
    "Ec256" => .ec256,
    "Ec384" => .ec384,
    "Ec521" => .ec521,
    "Ed25519" => .ed25519,
    "Rsa2048" => .rsa2048,
    "Rsa4096" => .rsa4096,
    "Rsa8192" => .rsa8192,
    _ => throw ArgumentError('Unknown PrivateKeyAlgorithm value: $value'),
  };
}
