import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol for remote connection.
enum MqttBridgeRemoteBrokerProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mqtt("mqtt"),
  webSocket("webSocket");

  static MqttBridgeRemoteBrokerProtocol fromValue(String value) =>
      switch (value) {
        "mqtt" => .mqtt,
        "webSocket" => .webSocket,
        _ => throw ArgumentError(
          'Unknown MqttBridgeRemoteBrokerProtocol value: $value',
        ),
      };
}
