import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of identity being specified, currently SystemAssigned and None are allowed.
enum ManagedServiceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueNone("None");

  static ManagedServiceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError(
      'Unknown ManagedServiceIdentityType value: $value',
    ),
  };
}
