import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the resource. The type 'SystemAssigned, UserAssigned' includes both an identity created by the system and a set of user assigned identities. The type 'None' will remove all identities from the service.
enum IdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned"),
  systemAssignedUserAssigned("SystemAssigned, UserAssigned");

  static IdentityType fromValue(String value) => switch (value) {
    "None" => .none,
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    "SystemAssigned, UserAssigned" => .systemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown IdentityType value: $value'),
  };
}
