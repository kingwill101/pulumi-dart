import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the resource mover service.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
