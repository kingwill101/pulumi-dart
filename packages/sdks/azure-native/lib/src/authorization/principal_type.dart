import 'package:pulumi/pulumi.dart' as pulumi;

/// The principal type of the assigned principal ID.
enum PrincipalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  user("User"),
  group("Group"),
  servicePrincipal("ServicePrincipal"),
  foreignGroup("ForeignGroup"),
  device("Device"),
  agentUser("AgentUser"),
  agentServicePrincipal("AgentServicePrincipal");

  static PrincipalType fromValue(String value) => switch (value) {
    "User" => .user,
    "Group" => .group,
    "ServicePrincipal" => .servicePrincipal,
    "ForeignGroup" => .foreignGroup,
    "Device" => .device,
    "AgentUser" => .agentUser,
    "AgentServicePrincipal" => .agentServicePrincipal,
    _ => throw ArgumentError('Unknown PrincipalType value: $value'),
  };
}
