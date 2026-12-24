import 'package:pulumi/pulumi.dart' as pulumi;

/// If enabled, allows connections using the MQTT protocol. Otherwise, MQTT connections to this registry will fail.
enum MqttConfigMqttEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mqttStateUnspecified("MQTT_STATE_UNSPECIFIED"),
  mqttEnabled("MQTT_ENABLED"),
  mqttDisabled("MQTT_DISABLED");

  static MqttConfigMqttEnabledState fromValue(String value) => switch (value) {
    "MQTT_STATE_UNSPECIFIED" => .mqttStateUnspecified,
    "MQTT_ENABLED" => .mqttEnabled,
    "MQTT_DISABLED" => .mqttDisabled,
    _ => throw ArgumentError(
      'Unknown MqttConfigMqttEnabledState value: $value',
    ),
  };
}
