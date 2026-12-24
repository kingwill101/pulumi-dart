import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether Dev Boxes in this pool are created with single sign on enabled. The also requires that single sign on be enabled on the tenant.
enum SingleSignOnStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static SingleSignOnStatus fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown SingleSignOnStatus value: $value'),
  };
}
