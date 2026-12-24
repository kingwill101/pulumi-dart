import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction of the route.
enum MqttBridgeRouteDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  remoteToLocal("remote-to-local"),
  localToRemote("local-to-remote");

  static MqttBridgeRouteDirection fromValue(String value) => switch (value) {
    "remote-to-local" => .remoteToLocal,
    "local-to-remote" => .localToRemote,
    _ => throw ArgumentError('Unknown MqttBridgeRouteDirection value: $value'),
  };
}
