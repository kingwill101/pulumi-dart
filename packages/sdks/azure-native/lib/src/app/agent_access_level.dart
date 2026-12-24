import 'package:pulumi/pulumi.dart' as pulumi;

/// The access level of the action
enum AgentAccessLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  low("Low"),
  high("High");

  static AgentAccessLevel fromValue(String value) => switch (value) {
    "Low" => .low,
    "High" => .high,
    _ => throw ArgumentError('Unknown AgentAccessLevel value: $value'),
  };
}
