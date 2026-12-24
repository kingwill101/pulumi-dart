import 'package:pulumi/pulumi.dart' as pulumi;

enum IdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  userAssigned("UserAssigned"),
  systemAssigned("SystemAssigned");

  static IdentityType fromValue(String value) => switch (value) {
    "UserAssigned" => .userAssigned,
    "SystemAssigned" => .systemAssigned,
    _ => throw ArgumentError('Unknown IdentityType value: $value'),
  };
}
