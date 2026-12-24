import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type.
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
