import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets pricing tier.
enum PricingTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  free("Free");

  static PricingTier fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Free" => .free,
    _ => throw ArgumentError('Unknown PricingTier value: $value'),
  };
}
