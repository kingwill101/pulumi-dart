import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to take when an unauthenticated client attempts to access the app.
enum UnauthenticatedClientAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRedirectToLoginPage("RedirectToLoginPage"),
  valueAllowAnonymous("AllowAnonymous");

  static UnauthenticatedClientAction fromValue(String value) => switch (value) {
    "RedirectToLoginPage" => .valueRedirectToLoginPage,
    "AllowAnonymous" => .valueAllowAnonymous,
    _ => throw ArgumentError(
      'Unknown UnauthenticatedClientAction value: $value',
    ),
  };
}
