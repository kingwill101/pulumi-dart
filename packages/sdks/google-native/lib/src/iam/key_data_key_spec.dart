import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The specifications for the key.
enum KeyDataKeySpec(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keySpecUnspecified("KEY_SPEC_UNSPECIFIED"),
  rsa2048("RSA_2048"),
  rsa3072("RSA_3072"),
  rsa4096("RSA_4096");

  static KeyDataKeySpec fromValue(String value) => switch (value) {
    "KEY_SPEC_UNSPECIFIED" => .keySpecUnspecified,
    "RSA_2048" => .rsa2048,
    "RSA_3072" => .rsa3072,
    "RSA_4096" => .rsa4096,
    _ => throw ArgumentError('Unknown KeyDataKeySpec value: $value'),
  };
}
