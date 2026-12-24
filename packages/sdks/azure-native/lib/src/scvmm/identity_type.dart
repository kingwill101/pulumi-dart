import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed service identity.
enum IdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned");

  static IdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    _ => throw ArgumentError('Unknown IdentityType value: $value'),
  };
}
