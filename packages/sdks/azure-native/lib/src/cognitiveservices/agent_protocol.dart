import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol used by the agent/exposed by a deployment.
enum AgentProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  agent("Agent"),
  a2A("A2A"),
  responses("Responses");

  static AgentProtocol fromValue(String value) => switch (value) {
    "Agent" => .agent,
    "A2A" => .a2A,
    "Responses" => .responses,
    _ => throw ArgumentError('Unknown AgentProtocol value: $value'),
  };
}
