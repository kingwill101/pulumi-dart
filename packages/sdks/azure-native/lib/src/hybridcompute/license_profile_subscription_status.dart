import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the subscription status of the product.
enum LicenseProfileSubscriptionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueEnabling("Enabling"),
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueDisabling("Disabling"),
  valueFailed("Failed");

  static LicenseProfileSubscriptionStatus fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "Enabling" => .valueEnabling,
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        "Disabling" => .valueDisabling,
        "Failed" => .valueFailed,
        _ => throw ArgumentError(
          'Unknown LicenseProfileSubscriptionStatus value: $value',
        ),
      };
}
