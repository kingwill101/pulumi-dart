import 'package:pulumi/pulumi.dart' as pulumi;

/// Scheme override. When specified, the task URI scheme is replaced by the provided value (HTTP or HTTPS).
enum UriOverrideSchemeCloudtasksV2beta3(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schemeUnspecified("SCHEME_UNSPECIFIED"),
  http("HTTP"),
  https("HTTPS");

  static UriOverrideSchemeCloudtasksV2beta3 fromValue(String value) =>
      switch (value) {
        "SCHEME_UNSPECIFIED" => .schemeUnspecified,
        "HTTP" => .http,
        "HTTPS" => .https,
        _ => throw ArgumentError(
          'Unknown UriOverrideSchemeCloudtasksV2beta3 value: $value',
        ),
      };
}
