import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of managed service identity.
enum ManagedServiceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned, UserAssigned"),
  valueNone("None");

  static ManagedServiceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    "SystemAssigned, UserAssigned" => .valueSystemAssignedUserAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError(
      'Unknown ManagedServiceIdentityType value: $value',
    ),
  };
}
