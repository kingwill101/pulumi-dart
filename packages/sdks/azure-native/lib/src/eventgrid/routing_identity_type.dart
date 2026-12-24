import 'package:pulumi/pulumi.dart' as pulumi;

/// Routing identity type for topic spaces configuration.
enum RoutingIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static RoutingIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown RoutingIdentityType value: $value'),
  };
}
