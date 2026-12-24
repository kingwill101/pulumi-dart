import 'package:pulumi/pulumi.dart' as pulumi;

/// RBAC setup mode.
enum RBACSetupMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  automatedCustomRole("AutomatedCustomRole"),
  automatedBuiltinRoles("AutomatedBuiltinRoles"),
  manual("Manual");

  static RBACSetupMode fromValue(String value) => switch (value) {
    "AutomatedCustomRole" => .automatedCustomRole,
    "AutomatedBuiltinRoles" => .automatedBuiltinRoles,
    "Manual" => .manual,
    _ => throw ArgumentError('Unknown RBACSetupMode value: $value'),
  };
}
