import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of a managed network Outbound Rule of a cognitive services account.
enum RuleStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inactive("Inactive"),
  active("Active"),
  provisioning("Provisioning"),
  deleting("Deleting"),
  failed("Failed");

  static RuleStatus fromValue(String value) => switch (value) {
    "Inactive" => .inactive,
    "Active" => .active,
    "Provisioning" => .provisioning,
    "Deleting" => .deleting,
    "Failed" => .failed,
    _ => throw ArgumentError('Unknown RuleStatus value: $value'),
  };
}
