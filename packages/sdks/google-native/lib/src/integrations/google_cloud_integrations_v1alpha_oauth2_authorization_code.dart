// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_access_token.dart';
import 'google_cloud_integrations_v1alpha_oauth2_authorization_code_request_type.dart';
import 'google_cloud_integrations_v1alpha_parameter_map.dart';

/// The OAuth Type where the client sends request with the client id and requested scopes to auth endpoint. User sees a consent screen and auth code is received at specified redirect url afterwards. The auth code is then combined with the client id and secret and sent to the token endpoint in exchange for the access and refresh token. The refresh token can be used to fetch new access tokens.
class const GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCode({
  /// The access token received from the token endpoint.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaAccessToken?>? accessToken,

  /// Indicates if the user has opted in Google Reauth Policy. If opted in, the refresh token will be valid for 20 hours, after which time users must re-authenticate in order to obtain a new one.
  final pulumi.Input<bool?>? applyReauthPolicy,

  /// The Auth Code that is used to initially retrieve the access token.
  final pulumi.Input<String?>? authCode,

  /// The auth url endpoint to send the auth code request to.
  final pulumi.Input<String?>? authEndpoint,

  /// The auth parameters sent along with the auth code request.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaParameterMap?>? authParams,

  /// The client's id.
  final pulumi.Input<String?>? clientId,

  /// The client's secret.
  final pulumi.Input<String?>? clientSecret,

  /// Represent how to pass parameters to fetch access token
  final pulumi.Input<
    GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCodeRequestType?
  >?
  requestType,

  /// A space-delimited list of requested scope permissions.
  final pulumi.Input<String?>? scope,

  /// The token url endpoint to send the token request to.
  final pulumi.Input<String?>? tokenEndpoint,

  /// The token parameters sent along with the token request.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaParameterMap?>? tokenParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaAccessToken,
            Map<String, dynamic>
          >(accessToken, (value) => value.toMap()),
      'applyReauthPolicy': ?applyReauthPolicy,
      'authCode': ?authCode,
      'authEndpoint': ?authEndpoint,
      'authParams':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaParameterMap,
            Map<String, dynamic>
          >(authParams, (value) => value.toMap()),
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'requestType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCodeRequestType,
            String
          >(requestType, (value) => value.wireValue),
      'scope': ?scope,
      'tokenEndpoint': ?tokenEndpoint,
      'tokenParams':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaParameterMap,
            Map<String, dynamic>
          >(tokenParams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalObjectInput(
        map['accessToken'],
        GoogleCloudIntegrationsV1alphaAccessToken.fromMap,
      ),
      applyReauthPolicy: pulumi.decodeOptionalInput(
        map['applyReauthPolicy'],
        pulumi.decodeBool,
      ),
      authCode: pulumi.decodeOptionalInput(
        map['authCode'],
        pulumi.decodeString,
      ),
      authEndpoint: pulumi.decodeOptionalInput(
        map['authEndpoint'],
        pulumi.decodeString,
      ),
      authParams: pulumi.decodeOptionalObjectInput(
        map['authParams'],
        GoogleCloudIntegrationsV1alphaParameterMap.fromMap,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      requestType: pulumi.decodeEnumOptionalInput(
        map['requestType'],
        GoogleCloudIntegrationsV1alphaOAuth2AuthorizationCodeRequestType
            .fromValue,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      tokenParams: pulumi.decodeOptionalObjectInput(
        map['tokenParams'],
        GoogleCloudIntegrationsV1alphaParameterMap.fromMap,
      ),
    );
  }
}
