import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of credential.
enum AuthCredentialsKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  oAuthClientCredentials("OAuthClientCredentials"),
  apiKeyAuthCredentials("ApiKeyAuthCredentials");

  static AuthCredentialsKind fromValue(String value) => switch (value) {
    "OAuthClientCredentials" => .oAuthClientCredentials,
    "ApiKeyAuthCredentials" => .apiKeyAuthCredentials,
    _ => throw ArgumentError('Unknown AuthCredentialsKind value: $value'),
  };
}
