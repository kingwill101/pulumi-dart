import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies if the server TLS is configured to be strict or permissive. This field can be set to one of the following: STRICT: Client certificate must be presented, connection is in TLS. PERMISSIVE: Client certificate can be omitted, connection can be either plaintext or TLS.
enum MutualTlsMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  invalid("INVALID"),
  permissive("PERMISSIVE"),
  strict("STRICT");

  static MutualTlsMode fromValue(String value) => switch (value) {
    "INVALID" => .invalid,
    "PERMISSIVE" => .permissive,
    "STRICT" => .strict,
    _ => throw ArgumentError('Unknown MutualTlsMode value: $value'),
  };
}
