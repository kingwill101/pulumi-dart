// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity-Aware Proxy
class const IdentityAwareProxyResponseAppengineV1beta({
  /// Whether the serving infrastructure will authenticate and authorize all incoming requests.If true, the oauth2_client_id and oauth2_client_secret fields must be non-empty.
  required final pulumi.Input<bool> enabled,

  /// OAuth2 client ID to use for the authentication flow.
  required final pulumi.Input<String> oauth2ClientId,

  /// OAuth2 client secret to use for the authentication flow.For security reasons, this value cannot be retrieved via the API. Instead, the SHA-256 hash of the value is returned in the oauth2_client_secret_sha256 field.@InputOnly
  required final pulumi.Input<String> oauth2ClientSecret,

  /// Hex-encoded SHA-256 hash of the client secret.
  required final pulumi.Input<String> oauth2ClientSecretSha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'oauth2ClientId': oauth2ClientId,
      'oauth2ClientSecret': oauth2ClientSecret,
      'oauth2ClientSecretSha256': oauth2ClientSecretSha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      oauth2ClientId: pulumi.decodeInput(
        map['oauth2ClientId'],
        pulumi.decodeString,
      ),
      oauth2ClientSecret: pulumi.decodeInput(
        map['oauth2ClientSecret'],
        pulumi.decodeString,
      ),
      oauth2ClientSecretSha256: pulumi.decodeInput(
        map['oauth2ClientSecretSha256'],
        pulumi.decodeString,
      ),
    );
  }
}
