import 'package:pulumi/pulumi.dart' as pulumi;

/// Values can be SystemAssigned or UserAssigned
enum CmkIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static CmkIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown CmkIdentityType value: $value'),
  };
}
