import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity type linked with the resource
enum ManagedServiceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned,UserAssigned");

  static ManagedServiceIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    "SystemAssigned,UserAssigned" => .valueSystemAssignedUserAssigned,
    _ => throw ArgumentError(
      'Unknown ManagedServiceIdentityType value: $value',
    ),
  };
}
