import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP Status code to use for the redirect.
enum HttpRouteRedirectResponseCodeNetworkservicesV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  responseCodeUnspecified("RESPONSE_CODE_UNSPECIFIED"),
  movedPermanentlyDefault("MOVED_PERMANENTLY_DEFAULT"),
  found("FOUND"),
  seeOther("SEE_OTHER"),
  temporaryRedirect("TEMPORARY_REDIRECT"),
  permanentRedirect("PERMANENT_REDIRECT");

  static HttpRouteRedirectResponseCodeNetworkservicesV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "RESPONSE_CODE_UNSPECIFIED" => .responseCodeUnspecified,
    "MOVED_PERMANENTLY_DEFAULT" => .movedPermanentlyDefault,
    "FOUND" => .found,
    "SEE_OTHER" => .seeOther,
    "TEMPORARY_REDIRECT" => .temporaryRedirect,
    "PERMANENT_REDIRECT" => .permanentRedirect,
    _ => throw ArgumentError(
      'Unknown HttpRouteRedirectResponseCodeNetworkservicesV1beta1 value: $value',
    ),
  };
}
