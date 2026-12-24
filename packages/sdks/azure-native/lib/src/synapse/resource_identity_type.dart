import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed identity for the workspace
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned,UserAssigned");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "SystemAssigned,UserAssigned" => .valueSystemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
