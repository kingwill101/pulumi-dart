// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config_connector_profile_properties_sapo_data_oauth_properties.dart';

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSapoData({
  /// Location of the SAPOData resource.
  required final pulumi.Input<String> applicationHostUrl,

  /// Application path to catalog service.
  required final pulumi.Input<String> applicationServicePath,

  /// Client number for the client creating the connection.
  required final pulumi.Input<String> clientNumber,

  /// Logon language of the SAPOData instance.
  final pulumi.Input<String?>? logonLanguage,

  /// SAPOData OAuth properties required for OAuth type authentication. See `connector_profile_config.connector_profile_properties.sapo_data.oauth_properties` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSapoDataOauthProperties?
  >?
  oauthProperties,

  /// Port number of the SAPOData instance.
  required final pulumi.Input<int> portNumber,

  /// Snowflake Private Link service name to be used for private data transfers.
  final pulumi.Input<String?>? privateLinkServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationHostUrl': applicationHostUrl,
      'applicationServicePath': applicationServicePath,
      'clientNumber': clientNumber,
      'logonLanguage': ?logonLanguage,
      'oauthProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSapoDataOauthProperties,
            Map<String, dynamic>
          >(oauthProperties, (value) => value.toMap()),
      'portNumber': portNumber,
      'privateLinkServiceName': ?privateLinkServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationHostUrl: pulumi.decodeInput(
        map['applicationHostUrl'],
        pulumi.decodeString,
      ),
      applicationServicePath: pulumi.decodeInput(
        map['applicationServicePath'],
        pulumi.decodeString,
      ),
      clientNumber: pulumi.decodeInput(
        map['clientNumber'],
        pulumi.decodeString,
      ),
      logonLanguage: pulumi.decodeOptionalInput(
        map['logonLanguage'],
        pulumi.decodeString,
      ),
      oauthProperties: pulumi.decodeOptionalObjectInput(
        map['oauthProperties'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSapoDataOauthProperties
            .fromMap,
      ),
      portNumber: pulumi.decodeInput(map['portNumber'], pulumi.decodeInt),
      privateLinkServiceName: pulumi.decodeOptionalInput(
        map['privateLinkServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
