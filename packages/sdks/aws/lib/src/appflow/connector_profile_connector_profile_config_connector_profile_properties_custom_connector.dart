// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config_connector_profile_properties_custom_connector_oauth2_properties.dart';

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesCustomConnector({
  /// OAuth 2.0 properties required for OAuth 2.0 authentication. See `connector_profile_config.connector_profile_properties.custom_connector.oauth2_properties` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesCustomConnectorOauth2Properties?
  >?
  oauth2Properties,

  /// Map of properties that are required to create a profile for the custom connector.
  final pulumi.Input<Map<String, String>?>? profileProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauth2Properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesCustomConnectorOauth2Properties,
            Map<String, dynamic>
          >(oauth2Properties, (value) => value.toMap()),
      'profileProperties': ?profileProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauth2Properties: pulumi.decodeOptionalObjectInput(
        map['oauth2Properties'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesCustomConnectorOauth2Properties
            .fromMap,
      ),
      profileProperties: pulumi.decodeOptionalInput(
        map['profileProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
