// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config_connector_profile_credentials_sapo_data_basic_auth_credentials.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_sapo_data_oauth_credentials.dart';

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoData({
  /// SAPOData basic authentication credentials. See `connector_profile_config.connector_profile_credentials.sapo_data.basic_auth_credentials` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoDataBasicAuthCredentials?
  >?
  basicAuthCredentials,

  /// SAPOData OAuth type authentication credentials. See `connector_profile_config.connector_profile_credentials.sapo_data.oauth_credentials` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoDataOauthCredentials?
  >?
  oauthCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuthCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoDataBasicAuthCredentials,
            Map<String, dynamic>
          >(basicAuthCredentials, (value) => value.toMap()),
      'oauthCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoDataOauthCredentials,
            Map<String, dynamic>
          >(oauthCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuthCredentials: pulumi.decodeOptionalObjectInput(
        map['basicAuthCredentials'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoDataBasicAuthCredentials
            .fromMap,
      ),
      oauthCredentials: pulumi.decodeOptionalObjectInput(
        map['oauthCredentials'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoDataOauthCredentials
            .fromMap,
      ),
    );
  }
}
