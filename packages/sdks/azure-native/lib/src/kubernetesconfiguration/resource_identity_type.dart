import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
