import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity type of the virtual machine. Specify None to opt-out of Managed Identities.
enum VmIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned");

  static VmIdentityType fromValue(String value) => switch (value) {
    "None" => .none,
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    _ => throw ArgumentError('Unknown VmIdentityType value: $value'),
  };
}
