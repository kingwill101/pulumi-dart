import 'package:pulumi/pulumi.dart' as pulumi;

/// Scheme override. When specified, the task URI scheme is replaced by the provided value (HTTP or HTTPS).
enum UriOverrideScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schemeUnspecified("SCHEME_UNSPECIFIED"),
  http("HTTP"),
  https("HTTPS");

  static UriOverrideScheme fromValue(String value) => switch (value) {
    "SCHEME_UNSPECIFIED" => .schemeUnspecified,
    "HTTP" => .http,
    "HTTPS" => .https,
    _ => throw ArgumentError('Unknown UriOverrideScheme value: $value'),
  };
}
