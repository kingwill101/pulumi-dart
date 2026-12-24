import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type.
enum FactoryIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned"),
  systemAssignedUserAssigned("SystemAssigned,UserAssigned");

  static FactoryIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    "SystemAssigned,UserAssigned" => .systemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown FactoryIdentityType value: $value'),
  };
}
