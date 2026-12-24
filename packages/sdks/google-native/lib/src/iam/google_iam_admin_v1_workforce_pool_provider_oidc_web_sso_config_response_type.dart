import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The Response Type to request for in the OIDC Authorization Request for web sign-in. The `CODE` Response Type is recommended to avoid the Implicit Flow, for security reasons.
enum GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigResponseType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  responseTypeUnspecified("RESPONSE_TYPE_UNSPECIFIED"),
  code("CODE"),
  idToken("ID_TOKEN");

  static GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigResponseType
  fromValue(String value) => switch (value) {
    "RESPONSE_TYPE_UNSPECIFIED" => .responseTypeUnspecified,
    "CODE" => .code,
    "ID_TOKEN" => .idToken,
    _ => throw ArgumentError(
      'Unknown GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigResponseType value: $value',
    ),
  };
}
