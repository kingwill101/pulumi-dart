import 'package:pulumi/pulumi.dart' as pulumi;

/// Enforcement mode for policy. AuditOnly, Enforce, or None.
enum PolicyAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAuditOnly("AuditOnly"),
  valueEnforce("Enforce"),
  valueNone("None");

  static PolicyAction fromValue(String value) => switch (value) {
    "AuditOnly" => .valueAuditOnly,
    "Enforce" => .valueEnforce,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown PolicyAction value: $value'),
  };
}
