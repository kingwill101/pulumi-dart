import 'package:pulumi/pulumi.dart' as pulumi;

enum RequestSchemeMatchValue(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hTTP("HTTP"),
  hTTPS("HTTPS");

  static RequestSchemeMatchValue fromValue(String value) => switch (value) {
    "HTTP" => .hTTP,
    "HTTPS" => .hTTPS,
    _ => throw ArgumentError('Unknown RequestSchemeMatchValue value: $value'),
  };
}
