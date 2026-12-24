import 'package:pulumi/pulumi.dart' as pulumi;

enum GrantType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAuthorizationCode("authorizationCode"),
  valueImplicit("implicit"),
  valueResourceOwnerPassword("resourceOwnerPassword"),
  valueClientCredentials("clientCredentials");

  static GrantType fromValue(String value) => switch (value) {
    "authorizationCode" => .valueAuthorizationCode,
    "implicit" => .valueImplicit,
    "resourceOwnerPassword" => .valueResourceOwnerPassword,
    "clientCredentials" => .valueClientCredentials,
    _ => throw ArgumentError('Unknown GrantType value: $value'),
  };
}
