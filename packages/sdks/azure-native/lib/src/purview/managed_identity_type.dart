import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity Type
enum ManagedIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  systemAssigned("SystemAssigned"),
  systemAssignedUserAssigned("SystemAssigned,UserAssigned");

  static ManagedIdentityType fromValue(String value) => switch (value) {
    "None" => .none,
    "SystemAssigned" => .systemAssigned,
    "SystemAssigned,UserAssigned" => .systemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown ManagedIdentityType value: $value'),
  };
}
