import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed identity used. The type 'SystemAssigned, UserAssigned' includes both an implicitly created identity and a set of user-assigned identities. The type 'None' will remove any identities.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueNone("None"),
  valueUserAssigned("UserAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned, UserAssigned");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "None" => .valueNone,
    "UserAssigned" => .valueUserAssigned,
    "SystemAssigned, UserAssigned" => .valueSystemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
