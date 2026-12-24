import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity type of the main principal.
enum IdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  userAssigned("UserAssigned");

  static IdentityType fromValue(String value) => switch (value) {
    "None" => .none,
    "UserAssigned" => .userAssigned,
    _ => throw ArgumentError('Unknown IdentityType value: $value'),
  };
}
