import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum PingStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  connectionLost("ConnectionLost"),
  inactive("Inactive"),
  online("Online");

  static PingStatus fromValue(String value) => switch (value) {
    "ConnectionLost" => .connectionLost,
    "Inactive" => .inactive,
    "Online" => .online,
    _ => throw ArgumentError('Unknown PingStatus value: $value'),
  };
}
