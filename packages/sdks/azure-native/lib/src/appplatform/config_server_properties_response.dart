// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_server_settings_response.dart';
import 'error_response.dart';

/// Config server git properties payload
class const ConfigServerPropertiesResponse({
  /// Settings of config server.
  final pulumi.Input<ConfigServerSettingsResponse?>? configServer,

  /// Enabled state of the config server. This is only used in Consumption tier.
  final pulumi.Input<String?>? enabledState,

  /// Error when apply config server settings.
  final pulumi.Input<ErrorResponse?>? error,

  /// State of the config server.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configServer':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigServerSettingsResponse,
            Map<String, dynamic>
          >(configServer, (value) => value.toMap()),
      'enabledState': ?enabledState,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configServer: pulumi.decodeOptionalObjectInput(
        map['configServer'],
        ConfigServerSettingsResponse.fromMap,
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
