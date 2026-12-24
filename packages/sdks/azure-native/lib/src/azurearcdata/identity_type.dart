import 'package:pulumi/pulumi.dart' as pulumi;

/// The method used for Entra authentication
enum IdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  valueUserAssignedManagedIdentity("UserAssignedManagedIdentity");

  static IdentityType fromValue(String value) => switch (value) {
    "SystemAssignedManagedIdentity" => .valueSystemAssignedManagedIdentity,
    "UserAssignedManagedIdentity" => .valueUserAssignedManagedIdentity,
    _ => throw ArgumentError('Unknown IdentityType value: $value'),
  };
}
