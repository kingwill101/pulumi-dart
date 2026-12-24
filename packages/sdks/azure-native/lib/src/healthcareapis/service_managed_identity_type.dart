import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of identity being specified, currently SystemAssigned and None are allowed.
enum ServiceManagedIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned,UserAssigned");

  static ServiceManagedIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    "SystemAssigned,UserAssigned" => .valueSystemAssignedUserAssigned,
    _ => throw ArgumentError(
      'Unknown ServiceManagedIdentityType value: $value',
    ),
  };
}
