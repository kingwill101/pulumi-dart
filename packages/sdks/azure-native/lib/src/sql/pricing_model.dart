import 'package:pulumi/pulumi.dart' as pulumi;

/// Pricing model of Managed Instance.
enum PricingModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRegular("Regular"),
  valueFreemium("Freemium");

  static PricingModel fromValue(String value) => switch (value) {
    "Regular" => .valueRegular,
    "Freemium" => .valueFreemium,
    _ => throw ArgumentError('Unknown PricingModel value: $value'),
  };
}
