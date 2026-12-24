import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The format of the public key.
enum PublicKeyFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keyFormatUnspecified("KEY_FORMAT_UNSPECIFIED"),
  pem("PEM");

  static PublicKeyFormat fromValue(String value) => switch (value) {
    "KEY_FORMAT_UNSPECIFIED" => .keyFormatUnspecified,
    "PEM" => .pem,
    _ => throw ArgumentError('Unknown PublicKeyFormat value: $value'),
  };
}
