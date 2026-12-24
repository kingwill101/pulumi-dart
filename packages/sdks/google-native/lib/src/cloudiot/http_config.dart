// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_config_http_enabled_state.dart';

/// The configuration of the HTTP bridge for a device registry.
class const HttpConfig({
  /// If enabled, allows devices to use DeviceService via the HTTP protocol. Otherwise, any requests to DeviceService will fail for this registry.
  final pulumi.Input<HttpConfigHttpEnabledState?>? httpEnabledState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpEnabledState':
          ?pulumi.Input.mapOptionalInputValue<
            HttpConfigHttpEnabledState,
            String
          >(httpEnabledState, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpEnabledState: pulumi.decodeEnumOptionalInput(
        map['httpEnabledState'],
        HttpConfigHttpEnabledState.fromValue,
      ),
    );
  }
}
