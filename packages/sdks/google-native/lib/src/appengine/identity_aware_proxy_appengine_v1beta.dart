// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity-Aware Proxy
class const IdentityAwareProxyAppengineV1beta({
  /// Whether the serving infrastructure will authenticate and authorize all incoming requests.If true, the oauth2_client_id and oauth2_client_secret fields must be non-empty.
  final pulumi.Input<bool?>? enabled,

  /// OAuth2 client ID to use for the authentication flow.
  final pulumi.Input<String?>? oauth2ClientId,

  /// OAuth2 client secret to use for the authentication flow.For security reasons, this value cannot be retrieved via the API. Instead, the SHA-256 hash of the value is returned in the oauth2_client_secret_sha256 field.@InputOnly
  final pulumi.Input<String?>? oauth2ClientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'oauth2ClientId': ?oauth2ClientId,
      'oauth2ClientSecret': ?oauth2ClientSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      oauth2ClientId: pulumi.decodeOptionalInput(
        map['oauth2ClientId'],
        pulumi.decodeString,
      ),
      oauth2ClientSecret: pulumi.decodeOptionalInput(
        map['oauth2ClientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
