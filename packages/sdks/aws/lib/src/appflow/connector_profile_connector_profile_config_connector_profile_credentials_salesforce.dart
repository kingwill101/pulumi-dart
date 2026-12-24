// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config_connector_profile_credentials_salesforce_oauth_request.dart';

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSalesforce({
  /// Credentials used to access protected Zendesk resources.
  final pulumi.Input<String?>? accessToken,

  /// Secret manager ARN, which contains the client ID and client secret of the connected app.
  final pulumi.Input<String?>? clientCredentialsArn,

  /// JSON web token (JWT) that authorizes access to Salesforce records.
  final pulumi.Input<String?>? jwtToken,

  /// OAuth 2.0 grant type used by the connector for OAuth 2.0 authentication. One of: `AUTHORIZATION_CODE`, `CLIENT_CREDENTIALS`.
  final pulumi.Input<String?>? oauth2GrantType,

  /// OAuth requirement needed to request security tokens from the connector endpoint. See `connector_profile_config.connector_profile_credentials.zendesk.oauth_request` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSalesforceOauthRequest?
  >?
  oauthRequest,

  /// Refresh token used to refresh an expired access token.
  final pulumi.Input<String?>? refreshToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'clientCredentialsArn': ?clientCredentialsArn,
      'jwtToken': ?jwtToken,
      'oauth2GrantType': ?oauth2GrantType,
      'oauthRequest':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSalesforceOauthRequest,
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
      clientCredentialsArn: pulumi.decodeOptionalInput(
        map['clientCredentialsArn'],
        pulumi.decodeString,
      ),
      jwtToken: pulumi.decodeOptionalInput(
        map['jwtToken'],
        pulumi.decodeString,
      ),
      oauth2GrantType: pulumi.decodeOptionalInput(
        map['oauth2GrantType'],
        pulumi.decodeString,
      ),
      oauthRequest: pulumi.decodeOptionalObjectInput(
        map['oauthRequest'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSalesforceOauthRequest
            .fromMap,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
    );
  }
}
