import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned,UserAssigned"),
  valueUserAssigned("UserAssigned"),
  valueNone("None");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "SystemAssigned,UserAssigned" => .valueSystemAssignedUserAssigned,
    "UserAssigned" => .valueUserAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
