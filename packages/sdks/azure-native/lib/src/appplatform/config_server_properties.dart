// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_server_settings.dart';
import 'error.dart';

/// Config server git properties payload
class const ConfigServerProperties({
  /// Settings of config server.
  final pulumi.Input<ConfigServerSettings?>? configServer,

  /// Enabled state of the config server. This is only used in Consumption tier.
  final pulumi.Input<dynamic>? enabledState,

  /// Error when apply config server settings.
  final pulumi.Input<Error?>? error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configServer':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigServerSettings,
            Map<String, dynamic>
          >(configServer, (value) => value.toMap()),
      'enabledState': ?enabledState,
      'error': ?pulumi.Input.mapOptionalInputValue<Error, Map<String, dynamic>>(
        error,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configServer: pulumi.decodeOptionalObjectInput(
        map['configServer'],
        ConfigServerSettings.fromMap,
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      error: pulumi.decodeOptionalObjectInput(map['error'], Error.fromMap),
    );
  }
}
