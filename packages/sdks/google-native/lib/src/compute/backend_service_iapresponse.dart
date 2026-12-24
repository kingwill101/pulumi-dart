// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_iapoauth2_client_info_response.dart';

/// Identity-Aware Proxy
class const BackendServiceIAPResponse({
  /// Whether the serving infrastructure will authenticate and authorize all incoming requests.
  required final pulumi.Input<bool> enabled,

  /// OAuth2 client ID to use for the authentication flow.
  required final pulumi.Input<String> oauth2ClientId,

  /// [Input Only] OAuth client info required to generate client id to be used for IAP.
  required final pulumi.Input<BackendServiceIAPOAuth2ClientInfoResponse>
  oauth2ClientInfo,

  /// OAuth2 client secret to use for the authentication flow. For security reasons, this value cannot be retrieved via the API. Instead, the SHA-256 hash of the value is returned in the oauth2ClientSecretSha256 field. @InputOnly
  required final pulumi.Input<String> oauth2ClientSecret,

  /// SHA256 hash value for the field oauth2_client_secret above.
  required final pulumi.Input<String> oauth2ClientSecretSha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'oauth2ClientId': oauth2ClientId,
      'oauth2ClientInfo':
          pulumi.Input.mapInputValue<
            BackendServiceIAPOAuth2ClientInfoResponse,
            Map<String, dynamic>
          >(oauth2ClientInfo, (value) => value.toMap()),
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
      oauth2ClientInfo: pulumi.decodeObjectInput(
        map['oauth2ClientInfo'],
        BackendServiceIAPOAuth2ClientInfoResponse.fromMap,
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
