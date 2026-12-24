import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameter used for deploying a Firewall: Select 'No' to skip deployment, 'Standard' to deploy the Standard SKU, or 'Premium' to deploy the Premium SKU.
enum FirewallCreationOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  standard("Standard"),
  premium("Premium");

  static FirewallCreationOptions fromValue(String value) => switch (value) {
    "None" => .none,
    "Standard" => .standard,
    "Premium" => .premium,
    _ => throw ArgumentError('Unknown FirewallCreationOptions value: $value'),
  };
}
