// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret.dart';

/// Parameters to support Oauth 2.0 Auth Code Grant Authentication. See https://www.rfc-editor.org/rfc/rfc6749#section-1.3.1 for more details.
class const Oauth2AuthCodeFlow({
  /// Authorization code to be exchanged for access and refresh tokens.
  final pulumi.Input<String?>? authCode,

  /// Auth URL for Authorization Code Flow
  final pulumi.Input<String?>? authUri,

  /// Client ID for user-provided OAuth app.
  final pulumi.Input<String?>? clientId,

  /// Client secret for user-provided OAuth app.
  final pulumi.Input<Secret?>? clientSecret,

  /// Whether to enable PKCE when the user performs the auth code flow.
  final pulumi.Input<bool?>? enablePkce,

  /// PKCE verifier to be used during the auth code exchange.
  final pulumi.Input<String?>? pkceVerifier,

  /// Redirect URI to be provided during the auth code exchange.
  final pulumi.Input<String?>? redirectUri,

  /// Scopes the connection will request when the user performs the auth code flow.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCode': ?authCode,
      'authUri': ?authUri,
      'clientId': ?clientId,
      'clientSecret':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            clientSecret,
            (value) => value.toMap(),
          ),
      'enablePkce': ?enablePkce,
      'pkceVerifier': ?pkceVerifier,
      'redirectUri': ?redirectUri,
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCode: pulumi.decodeOptionalInput(
        map['authCode'],
        pulumi.decodeString,
      ),
      authUri: pulumi.decodeOptionalInput(map['authUri'], pulumi.decodeString),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalObjectInput(
        map['clientSecret'],
        Secret.fromMap,
      ),
      enablePkce: pulumi.decodeOptionalInput(
        map['enablePkce'],
        pulumi.decodeBool,
      ),
      pkceVerifier: pulumi.decodeOptionalInput(
        map['pkceVerifier'],
        pulumi.decodeString,
      ),
      redirectUri: pulumi.decodeOptionalInput(
        map['redirectUri'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
