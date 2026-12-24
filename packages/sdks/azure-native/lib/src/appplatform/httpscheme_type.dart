import 'package:pulumi/pulumi.dart' as pulumi;

/// Scheme to use for connecting to the host. Defaults to HTTP.
///
/// Possible enum values:
/// - `"HTTP"` means that the scheme used will be http://
/// - `"HTTPS"` means that the scheme used will be https://
enum HTTPSchemeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHTTP("HTTP"),
  valueHTTPS("HTTPS");

  static HTTPSchemeType fromValue(String value) => switch (value) {
    "HTTP" => .valueHTTP,
    "HTTPS" => .valueHTTPS,
    _ => throw ArgumentError('Unknown HTTPSchemeType value: $value'),
  };
}
