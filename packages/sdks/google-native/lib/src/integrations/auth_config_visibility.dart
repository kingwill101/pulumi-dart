import 'package:pulumi/pulumi.dart' as pulumi;

/// The visibility of the auth config.
enum AuthConfigVisibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authConfigVisibilityUnspecified("AUTH_CONFIG_VISIBILITY_UNSPECIFIED"),
  private("PRIVATE"),
  clientVisible("CLIENT_VISIBLE");

  static AuthConfigVisibility fromValue(String value) => switch (value) {
    "AUTH_CONFIG_VISIBILITY_UNSPECIFIED" => .authConfigVisibilityUnspecified,
    "PRIVATE" => .private,
    "CLIENT_VISIBLE" => .clientVisible,
    _ => throw ArgumentError('Unknown AuthConfigVisibility value: $value'),
  };
}
