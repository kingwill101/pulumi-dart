import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type of the Access Connector Resource.
enum IdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned");

  static IdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    _ => throw ArgumentError('Unknown IdentityType value: $value'),
  };
}
