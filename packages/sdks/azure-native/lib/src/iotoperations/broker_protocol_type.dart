import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable or disable websockets.
enum BrokerProtocolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mqtt("Mqtt"),
  webSockets("WebSockets");

  static BrokerProtocolType fromValue(String value) => switch (value) {
    "Mqtt" => .mqtt,
    "WebSockets" => .webSockets,
    _ => throw ArgumentError('Unknown BrokerProtocolType value: $value'),
  };
}
