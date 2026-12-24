import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the type of deployment for the agent.
enum AgentDeploymentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managed("Managed"),
  hosted("Hosted"),
  custom("Custom");

  static AgentDeploymentType fromValue(String value) => switch (value) {
    "Managed" => .managed,
    "Hosted" => .hosted,
    "Custom" => .custom,
    _ => throw ArgumentError('Unknown AgentDeploymentType value: $value'),
  };
}
