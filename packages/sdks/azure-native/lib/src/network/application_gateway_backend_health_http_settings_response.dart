// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_health_server_response.dart';
import 'application_gateway_backend_http_settings_response.dart';

/// Application gateway BackendHealthHttp settings.
class const ApplicationGatewayBackendHealthHttpSettingsResponse({
  /// Reference to an ApplicationGatewayBackendHttpSettings resource.
  final pulumi.Input<ApplicationGatewayBackendHttpSettingsResponse?>?
  backendHttpSettings,

  /// List of ApplicationGatewayBackendHealthServer resources.
  final pulumi.Input<List<ApplicationGatewayBackendHealthServerResponse>?>?
  servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendHttpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayBackendHttpSettingsResponse,
            Map<String, dynamic>
          >(backendHttpSettings, (value) => value.toMap()),
      'servers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendHealthServerResponse>,
            List<Map<String, dynamic>>
          >(
            servers,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendHealthServerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendHttpSettings: pulumi.decodeOptionalObjectInput(
        map['backendHttpSettings'],
        ApplicationGatewayBackendHttpSettingsResponse.fromMap,
      ),
      servers: pulumi.decodeOptionalInput(
        map['servers'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendHealthServerResponse.fromMap,
        ),
      ),
    );
  }
}
