import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the Batch account.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned"),
  none("None");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    "None" => .none,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
