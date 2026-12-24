import 'package:pulumi/pulumi.dart' as pulumi;

/// A granular control type for authorization levels. Valid value is `AUTHORIZATION_TYPE_TRUST`.
enum AuthorizedOrgsDescAuthorizationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authorizationTypeUnspecified("AUTHORIZATION_TYPE_UNSPECIFIED"),
  authorizationTypeTrust("AUTHORIZATION_TYPE_TRUST");

  static AuthorizedOrgsDescAuthorizationType fromValue(String value) =>
      switch (value) {
        "AUTHORIZATION_TYPE_UNSPECIFIED" => .authorizationTypeUnspecified,
        "AUTHORIZATION_TYPE_TRUST" => .authorizationTypeTrust,
        _ => throw ArgumentError(
          'Unknown AuthorizedOrgsDescAuthorizationType value: $value',
        ),
      };
}
