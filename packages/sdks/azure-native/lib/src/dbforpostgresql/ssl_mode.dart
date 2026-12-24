import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL mode used by a migration. Default SSL mode for 'PostgreSQLSingleServer' is 'VerifyFull'. Default SSL mode for other source types is 'Prefer'.
enum SslMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  prefer("Prefer"),
  require("Require"),
  verifyCA("VerifyCA"),
  verifyFull("VerifyFull");

  static SslMode fromValue(String value) => switch (value) {
    "Prefer" => .prefer,
    "Require" => .require,
    "VerifyCA" => .verifyCA,
    "VerifyFull" => .verifyFull,
    _ => throw ArgumentError('Unknown SslMode value: $value'),
  };
}
