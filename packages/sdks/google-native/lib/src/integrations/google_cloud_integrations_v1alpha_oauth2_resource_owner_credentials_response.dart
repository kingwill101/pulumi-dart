// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_access_token_response.dart';
import 'google_cloud_integrations_v1alpha_parameter_map_response.dart';

/// For resource owner credentials grant, the client will ask the user for their authorization credentials (ususally a username and password) and send a POST request to the authorization server. The authorization server will respond with a JSON object containing the access token.
class const GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsResponse({
  /// Access token fetched from the authorization server.
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaAccessTokenResponse>
  accessToken,

  /// The client's ID.
  required final pulumi.Input<String> clientId,

  /// The client's secret.
  required final pulumi.Input<String> clientSecret,

  /// The user's password.
  required final pulumi.Input<String> password,

  /// Represent how to pass parameters to fetch access token
  required final pulumi.Input<String> requestType,

  /// A space-delimited list of requested scope permissions.
  required final pulumi.Input<String> scope,

  /// The token endpoint is used by the client to obtain an access token by presenting its authorization grant or refresh token.
  required final pulumi.Input<String> tokenEndpoint,

  /// Token parameters for the auth request.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaParameterMapResponse
  >
  tokenParams,

  /// The user's username.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaAccessTokenResponse,
            Map<String, dynamic>
          >(accessToken, (value) => value.toMap()),
      'clientId': clientId,
      'clientSecret': clientSecret,
      'password': password,
      'requestType': requestType,
      'scope': scope,
      'tokenEndpoint': tokenEndpoint,
      'tokenParams':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapResponse,
            Map<String, dynamic>
          >(tokenParams, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeObjectInput(
        map['accessToken'],
        GoogleCloudIntegrationsV1alphaAccessTokenResponse.fromMap,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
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
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
