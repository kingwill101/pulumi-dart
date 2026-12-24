// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_response.dart';

/// Parameters to support Oauth 2.0 Auth Code Grant Authentication. See https://www.rfc-editor.org/rfc/rfc6749#section-1.3.1 for more details.
class const Oauth2AuthCodeFlowResponse({
  /// Authorization code to be exchanged for access and refresh tokens.
  required final pulumi.Input<String> authCode,

  /// Auth URL for Authorization Code Flow
  required final pulumi.Input<String> authUri,

  /// Client ID for user-provided OAuth app.
  required final pulumi.Input<String> clientId,

  /// Client secret for user-provided OAuth app.
  required final pulumi.Input<SecretResponse> clientSecret,

  /// Whether to enable PKCE when the user performs the auth code flow.
  required final pulumi.Input<bool> enablePkce,

  /// PKCE verifier to be used during the auth code exchange.
  required final pulumi.Input<String> pkceVerifier,

  /// Redirect URI to be provided during the auth code exchange.
  required final pulumi.Input<String> redirectUri,

  /// Scopes the connection will request when the user performs the auth code flow.
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCode': authCode,
      'authUri': authUri,
      'clientId': clientId,
      'clientSecret':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            clientSecret,
            (value) => value.toMap(),
          ),
      'enablePkce': enablePkce,
      'pkceVerifier': pkceVerifier,
      'redirectUri': redirectUri,
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCode: pulumi.decodeInput(map['authCode'], pulumi.decodeString),
      authUri: pulumi.decodeInput(map['authUri'], pulumi.decodeString),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeObjectInput(
        map['clientSecret'],
        SecretResponse.fromMap,
      ),
      enablePkce: pulumi.decodeInput(map['enablePkce'], pulumi.decodeBool),
      pkceVerifier: pulumi.decodeInput(
        map['pkceVerifier'],
        pulumi.decodeString,
      ),
      redirectUri: pulumi.decodeInput(map['redirectUri'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
