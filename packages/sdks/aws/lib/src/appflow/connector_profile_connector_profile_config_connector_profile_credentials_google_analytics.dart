// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config_connector_profile_credentials_google_analytics_oauth_request.dart';

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsGoogleAnalytics({
  /// Credentials used to access protected Zendesk resources.
  final pulumi.Input<String?>? accessToken,

  /// Identifier for the desired client.
  required final pulumi.Input<String> clientId,

  /// Client secret used by the OAuth client to authenticate to the authorization server.
  required final pulumi.Input<String> clientSecret,

  /// OAuth requirement needed to request security tokens from the connector endpoint. See `connector_profile_config.connector_profile_credentials.zendesk.oauth_request` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsGoogleAnalyticsOauthRequest?
  >?
  oauthRequest,

  /// Refresh token used to refresh an expired access token.
  final pulumi.Input<String?>? refreshToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'oauthRequest':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsGoogleAnalyticsOauthRequest,
            Map<String, dynamic>
          >(oauthRequest, (value) => value.toMap()),
      'refreshToken': ?refreshToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      oauthRequest: pulumi.decodeOptionalObjectInput(
        map['oauthRequest'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsGoogleAnalyticsOauthRequest
            .fromMap,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
    );
  }
}
