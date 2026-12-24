// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of MQTT for a device registry.
class const MqttConfigResponse({
  /// If enabled, allows connections using the MQTT protocol. Otherwise, MQTT connections to this registry will fail.
  required final pulumi.Input<String> mqttEnabledState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mqttEnabledState': mqttEnabledState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mqttEnabledState: pulumi.decodeInput(
        map['mqttEnabledState'],
        pulumi.decodeString,
      ),
    );
  }
}
