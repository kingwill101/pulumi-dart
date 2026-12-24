import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies what features in AI Foundry network injection applies to. Currently only supports 'agent' for agent scenarios. 'none' means no network injection.
enum ScenarioType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("none"),
  valueAgent("agent");

  static ScenarioType fromValue(String value) => switch (value) {
    "none" => .valueNone,
    "agent" => .valueAgent,
    _ => throw ArgumentError('Unknown ScenarioType value: $value'),
  };
}
