import 'package:pulumi/pulumi.dart' as pulumi;

/// Which type of key and algorithm to use for the key. The default is currently a 2K RSA key. However this may change in the future.
enum KeyKeyAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keyAlgUnspecified("KEY_ALG_UNSPECIFIED"),
  keyAlgRsa1024("KEY_ALG_RSA_1024"),
  keyAlgRsa2048("KEY_ALG_RSA_2048");

  static KeyKeyAlgorithm fromValue(String value) => switch (value) {
    "KEY_ALG_UNSPECIFIED" => .keyAlgUnspecified,
    "KEY_ALG_RSA_1024" => .keyAlgRsa1024,
    "KEY_ALG_RSA_2048" => .keyAlgRsa2048,
    _ => throw ArgumentError('Unknown KeyKeyAlgorithm value: $value'),
  };
}
