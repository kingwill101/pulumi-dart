import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum for different types of AuthCredentials supported.
enum AuthCredentialsKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOAuthClientCredentials("OAuthClientCredentials"),
  valueApiKeyAuthCredentials("ApiKeyAuthCredentials");

  static AuthCredentialsKind fromValue(String value) => switch (value) {
    "OAuthClientCredentials" => .valueOAuthClientCredentials,
    "ApiKeyAuthCredentials" => .valueApiKeyAuthCredentials,
    _ => throw ArgumentError('Unknown AuthCredentialsKind value: $value'),
  };
}
