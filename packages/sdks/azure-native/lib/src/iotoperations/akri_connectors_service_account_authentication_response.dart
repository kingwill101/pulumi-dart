// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connectors_service_account_token_settings_response.dart';

/// AkriConnectorsServiceAccountAuthentication properties.
class const AkriConnectorsServiceAccountAuthenticationResponse({
  /// AkriConnectorsMqttAuthenticationMethod properties.
  /// Expected value is 'ServiceAccountToken'.
  required final pulumi.Input<String> method,

  /// The service account token for the MQTT connection.
  required final pulumi.Input<AkriConnectorsServiceAccountTokenSettingsResponse>
  serviceAccountTokenSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': method,
      'serviceAccountTokenSettings':
          pulumi.Input.mapInputValue<
            AkriConnectorsServiceAccountTokenSettingsResponse,
            Map<String, dynamic>
          >(serviceAccountTokenSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      serviceAccountTokenSettings: pulumi.decodeObjectInput(
        map['serviceAccountTokenSettings'],
        AkriConnectorsServiceAccountTokenSettingsResponse.fromMap,
      ),
    );
  }
}
