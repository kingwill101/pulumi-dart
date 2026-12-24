import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the connected cluster. The type 'SystemAssigned, includes a system created identity. The type 'None' means no identity is assigned to the connected cluster.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
