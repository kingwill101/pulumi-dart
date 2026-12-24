import 'package:pulumi/pulumi.dart' as pulumi;

/// The AutoRenew setting of the Enterprise subscription
enum MarketplaceAutoRenew(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static MarketplaceAutoRenew fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown MarketplaceAutoRenew value: $value'),
  };
}
