import 'package:pulumi/pulumi.dart' as pulumi;

/// The type.
enum IdentityManagementTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned"),
  actor("Actor"),
  delegatedResourceIdentity("DelegatedResourceIdentity");

  static IdentityManagementTypes fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    "Actor" => .actor,
    "DelegatedResourceIdentity" => .delegatedResourceIdentity,
    _ => throw ArgumentError('Unknown IdentityManagementTypes value: $value'),
  };
}
