import 'package:pulumi/pulumi.dart' as pulumi;

/// Scheme to use for connecting to the host. Defaults to HTTP.
enum Scheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHTTP("HTTP"),
  valueHTTPS("HTTPS");

  static Scheme fromValue(String value) => switch (value) {
    "HTTP" => .valueHTTP,
    "HTTPS" => .valueHTTPS,
    _ => throw ArgumentError('Unknown Scheme value: $value'),
  };
}
