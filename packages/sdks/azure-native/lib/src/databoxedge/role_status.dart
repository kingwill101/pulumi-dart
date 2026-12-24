import 'package:pulumi/pulumi.dart' as pulumi;

/// Role status.
enum RoleStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static RoleStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown RoleStatus value: $value'),
  };
}
