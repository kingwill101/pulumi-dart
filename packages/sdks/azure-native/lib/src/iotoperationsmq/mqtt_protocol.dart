import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol to use for connecting with Brokers.
enum MqttProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  v3("v3"),
  v5("v5");

  static MqttProtocol fromValue(String value) => switch (value) {
    "v3" => .v3,
    "v5" => .v5,
    _ => throw ArgumentError('Unknown MqttProtocol value: $value'),
  };
}
