import 'package:pulumi/pulumi.dart' as pulumi;

/// 30x code to use when performing redirects for the secure field. Defaults to 302.
enum UrlMapRedirectHttpResponseCodeAppengineV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  redirectHttpResponseCodeUnspecified(
    "REDIRECT_HTTP_RESPONSE_CODE_UNSPECIFIED",
  ),
  redirectHttpResponseCode301("REDIRECT_HTTP_RESPONSE_CODE_301"),
  redirectHttpResponseCode302("REDIRECT_HTTP_RESPONSE_CODE_302"),
  redirectHttpResponseCode303("REDIRECT_HTTP_RESPONSE_CODE_303"),
  redirectHttpResponseCode307("REDIRECT_HTTP_RESPONSE_CODE_307");

  static UrlMapRedirectHttpResponseCodeAppengineV1beta fromValue(
    String value,
  ) => switch (value) {
    "REDIRECT_HTTP_RESPONSE_CODE_UNSPECIFIED" =>
      .redirectHttpResponseCodeUnspecified,
    "REDIRECT_HTTP_RESPONSE_CODE_301" => .redirectHttpResponseCode301,
    "REDIRECT_HTTP_RESPONSE_CODE_302" => .redirectHttpResponseCode302,
    "REDIRECT_HTTP_RESPONSE_CODE_303" => .redirectHttpResponseCode303,
    "REDIRECT_HTTP_RESPONSE_CODE_307" => .redirectHttpResponseCode307,
    _ => throw ArgumentError(
      'Unknown UrlMapRedirectHttpResponseCodeAppengineV1beta value: $value',
    ),
  };
}
