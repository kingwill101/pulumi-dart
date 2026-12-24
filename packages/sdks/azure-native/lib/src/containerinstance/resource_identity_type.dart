import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the NGroup. The type 'SystemAssigned, UserAssigned' includes both an implicitly created identity and a set of user assigned identities. The type 'None' will remove any identities from the NGroup.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned"),
  systemAssignedUserAssigned("SystemAssigned, UserAssigned"),
  none("None");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    "SystemAssigned, UserAssigned" => .systemAssignedUserAssigned,
    "None" => .none,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
