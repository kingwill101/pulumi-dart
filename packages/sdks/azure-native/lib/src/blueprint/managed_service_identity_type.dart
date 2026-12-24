import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the managed identity.
enum ManagedServiceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static ManagedServiceIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError(
      'Unknown ManagedServiceIdentityType value: $value',
    ),
  };
}
