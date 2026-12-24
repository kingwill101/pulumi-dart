import 'package:pulumi/pulumi.dart' as pulumi;

/// Trust Model of the SSL connection
enum SslConfigTrustModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  public("PUBLIC"),
  private("PRIVATE"),
  insecure("INSECURE");

  static SslConfigTrustModel fromValue(String value) => switch (value) {
    "PUBLIC" => .public,
    "PRIVATE" => .private,
    "INSECURE" => .insecure,
    _ => throw ArgumentError('Unknown SslConfigTrustModel value: $value'),
  };
}
