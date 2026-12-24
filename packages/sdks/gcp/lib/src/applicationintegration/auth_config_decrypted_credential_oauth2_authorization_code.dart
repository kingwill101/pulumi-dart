// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_decrypted_credential_oauth2_authorization_code_auth_params.dart';
import 'auth_config_decrypted_credential_oauth2_authorization_code_token_params.dart';

class const AuthConfigDecryptedCredentialOauth2AuthorizationCode({
  /// Indicates if the user has opted in Google Reauth Policy. If opted in, the refresh token will be valid for 20 hours, after which time users must re-authenticate in order to obtain a new one.
  final pulumi.Input<bool?>? applyReauthPolicy,

  /// The auth url endpoint to send the auth code request to.
  final pulumi.Input<String?>? authEndpoint,

  /// The auth parameters sent along with the auth code request.
  final pulumi.Input<
    AuthConfigDecryptedCredentialOauth2AuthorizationCodeAuthParams?
  >?
  authParams,

  /// The client's id.
  final pulumi.Input<String?>? clientId,

  /// The client's secret.
  final pulumi.Input<String?>? clientSecret,

  /// Represent how to pass parameters to fetch access token Possible values: ["REQUEST_BODY", "QUERY_PARAMETERS", "ENCODED_HEADER"]
  final pulumi.Input<String?>? requestType,

  /// A space-delimited list of requested scope permissions.
  final pulumi.Input<String?>? scope,

  /// The token url endpoint to send the token request to.
  final pulumi.Input<String?>? tokenEndpoint,

  /// The token parameters sent along with the token request.
  final pulumi.Input<
    AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParams?
  >?
  tokenParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyReauthPolicy': ?applyReauthPolicy,
      'authEndpoint': ?authEndpoint,
      'authParams':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2AuthorizationCodeAuthParams,
            Map<String, dynamic>
          >(authParams, (value) => value.toMap()),
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'requestType': ?requestType,
      'scope': ?scope,
      'tokenEndpoint': ?tokenEndpoint,
      'tokenParams':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParams,
            Map<String, dynamic>
          >(tokenParams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyReauthPolicy: pulumi.decodeOptionalInput(
        map['applyReauthPolicy'],
        pulumi.decodeBool,
      ),
      authEndpoint: pulumi.decodeOptionalInput(
        map['authEndpoint'],
        pulumi.decodeString,
      ),
      authParams: pulumi.decodeOptionalObjectInput(
        map['authParams'],
        AuthConfigDecryptedCredentialOauth2AuthorizationCodeAuthParams.fromMap,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      requestType: pulumi.decodeOptionalInput(
        map['requestType'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      tokenParams: pulumi.decodeOptionalObjectInput(
        map['tokenParams'],
        AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParams.fromMap,
      ),
    );
  }
}
