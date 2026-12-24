import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the kind of Entra identity described by this object.
enum IdentityKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  agentBlueprint("AgentBlueprint"),
  agentInstance("AgentInstance"),
  agenticUser("AgenticUser"),
  managed("Managed"),
  none("None");

  static IdentityKind fromValue(String value) => switch (value) {
    "AgentBlueprint" => .agentBlueprint,
    "AgentInstance" => .agentInstance,
    "AgenticUser" => .agenticUser,
    "Managed" => .managed,
    "None" => .none,
    _ => throw ArgumentError('Unknown IdentityKind value: $value'),
  };
}
