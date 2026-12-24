import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type
enum ManagedIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueUserAssigned("UserAssigned"),
  valueSystemAssigned("SystemAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned,UserAssigned");

  static ManagedIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "UserAssigned" => .valueUserAssigned,
    "SystemAssigned" => .valueSystemAssigned,
    "SystemAssigned,UserAssigned" => .valueSystemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown ManagedIdentityType value: $value'),
  };
}
