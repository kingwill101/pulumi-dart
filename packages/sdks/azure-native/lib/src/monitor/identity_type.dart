import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of managed service identity.
enum IdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned"),
  valueNone("None");

  static IdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown IdentityType value: $value'),
  };
}
