import 'package:pulumi/pulumi.dart' as pulumi;

enum ServerBindingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  restartNodeOnAnyServer("RESTART_NODE_ON_ANY_SERVER"),
  restartNodeOnMinimalServers("RESTART_NODE_ON_MINIMAL_SERVERS"),
  serverBindingTypeUnspecified("SERVER_BINDING_TYPE_UNSPECIFIED");

  static ServerBindingType fromValue(String value) => switch (value) {
    "RESTART_NODE_ON_ANY_SERVER" => .restartNodeOnAnyServer,
    "RESTART_NODE_ON_MINIMAL_SERVERS" => .restartNodeOnMinimalServers,
    "SERVER_BINDING_TYPE_UNSPECIFIED" => .serverBindingTypeUnspecified,
    _ => throw ArgumentError('Unknown ServerBindingType value: $value'),
  };
}
