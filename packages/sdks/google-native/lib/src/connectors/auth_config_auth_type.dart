import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of authentication configured.
enum AuthConfigAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authTypeUnspecified("AUTH_TYPE_UNSPECIFIED"),
  userPassword("USER_PASSWORD"),
  oauth2JwtBearer("OAUTH2_JWT_BEARER"),
  oauth2ClientCredentials("OAUTH2_CLIENT_CREDENTIALS"),
  sshPublicKey("SSH_PUBLIC_KEY"),
  oauth2AuthCodeFlow("OAUTH2_AUTH_CODE_FLOW");

  static AuthConfigAuthType fromValue(String value) => switch (value) {
    "AUTH_TYPE_UNSPECIFIED" => .authTypeUnspecified,
    "USER_PASSWORD" => .userPassword,
    "OAUTH2_JWT_BEARER" => .oauth2JwtBearer,
    "OAUTH2_CLIENT_CREDENTIALS" => .oauth2ClientCredentials,
    "SSH_PUBLIC_KEY" => .sshPublicKey,
    "OAUTH2_AUTH_CODE_FLOW" => .oauth2AuthCodeFlow,
    _ => throw ArgumentError('Unknown AuthConfigAuthType value: $value'),
  };
}
