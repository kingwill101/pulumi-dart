import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the identity type: systemAssigned, userAssigned, None
enum ManagedIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static ManagedIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown ManagedIdentityType value: $value'),
  };
}
