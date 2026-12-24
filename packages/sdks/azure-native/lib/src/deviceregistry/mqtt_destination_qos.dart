import 'package:pulumi/pulumi.dart' as pulumi;

/// The MQTT QoS setting. Defaults to QoS 1.
enum MqttDestinationQos(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  qos0("Qos0"),
  qos1("Qos1");

  static MqttDestinationQos fromValue(String value) => switch (value) {
    "Qos0" => .qos0,
    "Qos1" => .qos1,
    _ => throw ArgumentError('Unknown MqttDestinationQos value: $value'),
  };
}
