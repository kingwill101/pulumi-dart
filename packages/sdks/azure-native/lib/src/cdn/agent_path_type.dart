import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the path.
enum AgentPathType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  chat("Chat"),
  mcpServer("McpServer");

  static AgentPathType fromValue(String value) => switch (value) {
    "Chat" => .chat,
    "McpServer" => .mcpServer,
    _ => throw ArgumentError('Unknown AgentPathType value: $value'),
  };
}
