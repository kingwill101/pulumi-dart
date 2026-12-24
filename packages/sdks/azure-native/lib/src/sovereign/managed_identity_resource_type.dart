import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed identity.
enum ManagedIdentityResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned");

  static ManagedIdentityResourceType fromValue(String value) => switch (value) {
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    _ => throw ArgumentError(
      'Unknown ManagedIdentityResourceType value: $value',
    ),
  };
}
