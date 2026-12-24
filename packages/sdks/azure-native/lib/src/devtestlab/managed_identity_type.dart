import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed identity.
enum ManagedIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned"),
  systemAssignedUserAssigned("SystemAssigned,UserAssigned");

  static ManagedIdentityType fromValue(String value) => switch (value) {
    "None" => .none,
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    "SystemAssigned,UserAssigned" => .systemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown ManagedIdentityType value: $value'),
  };
}
