// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_access_token_response.dart';
import 'google_cloud_integrations_v1alpha_parameter_map_response.dart';

/// The OAuth Type where the client sends request with the client id and requested scopes to auth endpoint. User sees a consent screen and auth code is received at specified redirect url afterwards. The auth code is then combined with the client id and secret and sent to the token endpoint in exchange for the access and refresh token. The refresh token can be used to fetch new access tokens.
class const GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCodeResponse({
  /// The access token received from the token endpoint.
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaAccessTokenResponse>
  accessToken,

  /// Indicates if the user has opted in Google Reauth Policy. If opted in, the refresh token will be valid for 20 hours, after which time users must re-authenticate in order to obtain a new one.
  required final pulumi.Input<bool> applyReauthPolicy,

  /// The Auth Code that is used to initially retrieve the access token.
  required final pulumi.Input<String> authCode,

  /// The auth url endpoint to send the auth code request to.
  required final pulumi.Input<String> authEndpoint,

  /// The auth parameters sent along with the auth code request.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaParameterMapResponse
  >
  authParams,

  /// The client's id.
  required final pulumi.Input<String> clientId,

  /// The client's secret.
  required final pulumi.Input<String> clientSecret,

  /// Represent how to pass parameters to fetch access token
  required final pulumi.Input<String> requestType,

  /// A space-delimited list of requested scope permissions.
  required final pulumi.Input<String> scope,

  /// The token url endpoint to send the token request to.
  required final pulumi.Input<String> tokenEndpoint,

  /// The token parameters sent along with the token request.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaParameterMapResponse
  >
  tokenParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaAccessTokenResponse,
            Map<String, dynamic>
          >(accessToken, (value) => value.toMap()),
      'applyReauthPolicy': applyReauthPolicy,
      'authCode': authCode,
      'authEndpoint': authEndpoint,
      'authParams':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapResponse,
            Map<String, dynamic>
          >(authParams, (value) => value.toMap()),
      'clientId': clientId,
      'clientSecret': clientSecret,
      'requestType': requestType,
      'scope': scope,
      'tokenEndpoint': tokenEndpoint,
      'tokenParams':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapResponse,
            Map<String, dynamic>
          >(tokenParams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeObjectInput(
        map['accessToken'],
        GoogleCloudIntegrationsV1alphaAccessTokenResponse.fromMap,
      ),
      applyReauthPolicy: pulumi.decodeInput(
        map['applyReauthPolicy'],
        pulumi.decodeBool,
      ),
      authCode: pulumi.decodeInput(map['authCode'], pulumi.decodeString),
      authEndpoint: pulumi.decodeInput(
        map['authEndpoint'],
        pulumi.decodeString,
      ),
      authParams: pulumi.decodeObjectInput(
        map['authParams'],
        GoogleCloudIntegrationsV1alphaParameterMapResponse.fromMap,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      requestType: pulumi.decodeInput(map['requestType'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      tokenParams: pulumi.decodeObjectInput(
        map['tokenParams'],
        GoogleCloudIntegrationsV1alphaParameterMapResponse.fromMap,
      ),
    );
  }
}
