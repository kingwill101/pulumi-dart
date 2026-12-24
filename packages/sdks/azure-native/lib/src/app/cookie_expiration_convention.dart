import 'package:pulumi/pulumi.dart' as pulumi;

/// The convention used when determining the session cookie's expiration.
enum CookieExpirationConvention(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFixedTime("FixedTime"),
  valueIdentityProviderDerived("IdentityProviderDerived");

  static CookieExpirationConvention fromValue(String value) => switch (value) {
    "FixedTime" => .valueFixedTime,
    "IdentityProviderDerived" => .valueIdentityProviderDerived,
    _ => throw ArgumentError(
      'Unknown CookieExpirationConvention value: $value',
    ),
  };
}
