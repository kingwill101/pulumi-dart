// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config_connector_profile_credentials_custom_connector_api_key.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_custom_connector_basic.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_custom_connector_custom.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_custom_connector_oauth2.dart';

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnector({
  /// Unique alphanumeric identifier used to authenticate a user, developer, or calling program to your API.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorApiKey?
  >?
  apiKey,

  /// Authentication type that the custom connector uses for authenticating while creating a connector profile. One of: `APIKEY`, `BASIC`, `CUSTOM`, `OAUTH2`.
  required final pulumi.Input<String> authenticationType,

  /// Basic credentials that are required for the authentication of the user. See `connector_profile_config.connector_profile_credentials.custom_connector.basic` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorBasic?
  >?
  basic,

  /// Credentials required when the connector uses the custom authentication mechanism. See `connector_profile_config.connector_profile_credentials.custom_connector.custom` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorCustom?
  >?
  custom,

  /// OAuth 2.0 credentials required for the authentication of the user. See `connector_profile_config.connector_profile_credentials.custom_connector.oauth2` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorOauth2?
  >?
  oauth2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorApiKey,
            Map<String, dynamic>
          >(apiKey, (value) => value.toMap()),
      'authenticationType': authenticationType,
      'basic':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorBasic,
            Map<String, dynamic>
          >(basic, (value) => value.toMap()),
      'custom':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorCustom,
            Map<String, dynamic>
          >(custom, (value) => value.toMap()),
      'oauth2':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorOauth2,
            Map<String, dynamic>
          >(oauth2, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalObjectInput(
        map['apiKey'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorApiKey
            .fromMap,
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      basic: pulumi.decodeOptionalObjectInput(
        map['basic'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorBasic
            .fromMap,
      ),
      custom: pulumi.decodeOptionalObjectInput(
        map['custom'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorCustom
            .fromMap,
      ),
      oauth2: pulumi.decodeOptionalObjectInput(
        map['oauth2'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorOauth2
            .fromMap,
      ),
    );
  }
}
