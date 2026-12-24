import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed identity assigned to this resource.
enum ManagedIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned"),
  systemAndUserAssigned("SystemAssigned,UserAssigned");

  static ManagedIdentityType fromValue(String value) => switch (value) {
    "None" => .none,
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    "SystemAssigned,UserAssigned" => .systemAndUserAssigned,
    _ => throw ArgumentError('Unknown ManagedIdentityType value: $value'),
  };
}
