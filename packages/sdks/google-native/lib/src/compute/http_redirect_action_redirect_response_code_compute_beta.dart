import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP Status code to use for this RedirectAction. Supported values are: - MOVED_PERMANENTLY_DEFAULT, which is the default value and corresponds to 301. - FOUND, which corresponds to 302. - SEE_OTHER which corresponds to 303. - TEMPORARY_REDIRECT, which corresponds to 307. In this case, the request method is retained. - PERMANENT_REDIRECT, which corresponds to 308. In this case, the request method is retained.
enum HttpRedirectActionRedirectResponseCodeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  found("FOUND"),
  movedPermanentlyDefault("MOVED_PERMANENTLY_DEFAULT"),
  permanentRedirect("PERMANENT_REDIRECT"),
  seeOther("SEE_OTHER"),
  temporaryRedirect("TEMPORARY_REDIRECT");

  static HttpRedirectActionRedirectResponseCodeComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "FOUND" => .found,
    "MOVED_PERMANENTLY_DEFAULT" => .movedPermanentlyDefault,
    "PERMANENT_REDIRECT" => .permanentRedirect,
    "SEE_OTHER" => .seeOther,
    "TEMPORARY_REDIRECT" => .temporaryRedirect,
    _ => throw ArgumentError(
      'Unknown HttpRedirectActionRedirectResponseCodeComputeBeta value: $value',
    ),
  };
}
