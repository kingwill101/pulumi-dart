// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_access_token.dart';
import 'google_cloud_integrations_v1alpha_oauth2_resource_owner_credentials_request_type.dart';
import 'google_cloud_integrations_v1alpha_parameter_map.dart';

/// For resource owner credentials grant, the client will ask the user for their authorization credentials (ususally a username and password) and send a POST request to the authorization server. The authorization server will respond with a JSON object containing the access token.
class const GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentials({
  /// Access token fetched from the authorization server.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaAccessToken?>? accessToken,

  /// The client's ID.
  final pulumi.Input<String?>? clientId,

  /// The client's secret.
  final pulumi.Input<String?>? clientSecret,

  /// The user's password.
  final pulumi.Input<String?>? password,

  /// Represent how to pass parameters to fetch access token
  final pulumi.Input<
    GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsRequestType?
  >?
  requestType,

  /// A space-delimited list of requested scope permissions.
  final pulumi.Input<String?>? scope,

  /// The token endpoint is used by the client to obtain an access token by presenting its authorization grant or refresh token.
  final pulumi.Input<String?>? tokenEndpoint,

  /// Token parameters for the auth request.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaParameterMap?>? tokenParams,

  /// The user's username.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaAccessToken,
            Map<String, dynamic>
          >(accessToken, (value) => value.toMap()),
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'password': ?password,
      'requestType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsRequestType,
            String
          >(requestType, (value) => value.wireValue),
      'scope': ?scope,
      'tokenEndpoint': ?tokenEndpoint,
      'tokenParams':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaParameterMap,
            Map<String, dynamic>
          >(tokenParams, (value) => value.toMap()),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalObjectInput(
        map['accessToken'],
        GoogleCloudIntegrationsV1alphaAccessToken.fromMap,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      requestType: pulumi.decodeEnumOptionalInput(
        map['requestType'],
        GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsRequestType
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
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
