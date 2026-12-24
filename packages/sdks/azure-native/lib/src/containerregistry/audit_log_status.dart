import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether audit logs are enabled on the connected registry.
enum AuditLogStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static AuditLogStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown AuditLogStatus value: $value'),
  };
}
