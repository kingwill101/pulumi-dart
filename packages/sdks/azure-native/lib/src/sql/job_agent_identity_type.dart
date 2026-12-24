import 'package:pulumi/pulumi.dart' as pulumi;

/// The job agent identity type
enum JobAgentIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned"),
  valueSystemAssignedUserAssigned("SystemAssignedUserAssigned");

  static JobAgentIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    "SystemAssignedUserAssigned" => .valueSystemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown JobAgentIdentityType value: $value'),
  };
}
