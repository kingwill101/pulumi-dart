import 'package:pulumi/pulumi.dart' as pulumi;

/// OAuth2 grant type options
enum OAuth2GrantType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authorizationCode("AuthorizationCode"),
  clientCredentials("ClientCredentials");

  static OAuth2GrantType fromValue(String value) => switch (value) {
    "AuthorizationCode" => .authorizationCode,
    "ClientCredentials" => .clientCredentials,
    _ => throw ArgumentError('Unknown OAuth2GrantType value: $value'),
  };
}
