import 'package:pulumi/pulumi.dart' as pulumi;

/// Credential type associated with auth config.
enum GoogleCloudIntegrationsV1alphaCredentialCredentialType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  credentialTypeUnspecified("CREDENTIAL_TYPE_UNSPECIFIED"),
  usernameAndPassword("USERNAME_AND_PASSWORD"),
  apiKey("API_KEY"),
  oauth2AuthorizationCode("OAUTH2_AUTHORIZATION_CODE"),
  oauth2Implicit("OAUTH2_IMPLICIT"),
  oauth2ClientCredentials("OAUTH2_CLIENT_CREDENTIALS"),
  oauth2ResourceOwnerCredentials("OAUTH2_RESOURCE_OWNER_CREDENTIALS"),
  jwt("JWT"),
  authToken("AUTH_TOKEN"),
  serviceAccount("SERVICE_ACCOUNT"),
  clientCertificateOnly("CLIENT_CERTIFICATE_ONLY"),
  oidcToken("OIDC_TOKEN");

  static GoogleCloudIntegrationsV1alphaCredentialCredentialType fromValue(
    String value,
  ) => switch (value) {
    "CREDENTIAL_TYPE_UNSPECIFIED" => .credentialTypeUnspecified,
    "USERNAME_AND_PASSWORD" => .usernameAndPassword,
    "API_KEY" => .apiKey,
    "OAUTH2_AUTHORIZATION_CODE" => .oauth2AuthorizationCode,
    "OAUTH2_IMPLICIT" => .oauth2Implicit,
    "OAUTH2_CLIENT_CREDENTIALS" => .oauth2ClientCredentials,
    "OAUTH2_RESOURCE_OWNER_CREDENTIALS" => .oauth2ResourceOwnerCredentials,
    "JWT" => .jwt,
    "AUTH_TOKEN" => .authToken,
    "SERVICE_ACCOUNT" => .serviceAccount,
    "CLIENT_CERTIFICATE_ONLY" => .clientCertificateOnly,
    "OIDC_TOKEN" => .oidcToken,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaCredentialCredentialType value: $value',
    ),
  };
}
