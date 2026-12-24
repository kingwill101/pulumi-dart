import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to take when an unauthenticated client attempts to access the app.
enum UnauthenticatedClientActionV2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRedirectToLoginPage("RedirectToLoginPage"),
  valueAllowAnonymous("AllowAnonymous"),
  valueReturn401("Return401"),
  valueReturn403("Return403");

  static UnauthenticatedClientActionV2 fromValue(String value) =>
      switch (value) {
        "RedirectToLoginPage" => .valueRedirectToLoginPage,
        "AllowAnonymous" => .valueAllowAnonymous,
        "Return401" => .valueReturn401,
        "Return403" => .valueReturn403,
        _ => throw ArgumentError(
          'Unknown UnauthenticatedClientActionV2 value: $value',
        ),
      };
}
