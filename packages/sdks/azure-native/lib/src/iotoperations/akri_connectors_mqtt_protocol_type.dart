import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol to use for the connection. Currently only `mqtt` is supported.
enum AkriConnectorsMqttProtocolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mqtt("Mqtt");

  static AkriConnectorsMqttProtocolType fromValue(String value) =>
      switch (value) {
        "Mqtt" => .mqtt,
        _ => throw ArgumentError(
          'Unknown AkriConnectorsMqttProtocolType value: $value',
        ),
      };
}
